/// The backend sends a clinic's extra details as one line, for example
/// "Vzdialenosť: 0.8 km · Ordinačné hodiny: Po 07:00-15:00; Ut 07:00-13:00 ·
/// Poisťovne: VšZP, Dôvera". The labels come from the backend's texts, so
/// they are kept as they are, in its language.
library;

/// One part of the details: "Ordinačné hodiny" with its rows.
class ClinicInfoPart {
  const ClinicInfoPart({this.label, required this.rows});

  /// "Ordinačné hodiny"; null when the part has no label.
  final String? label;

  /// "Po 07:00-15:00", "Ut 07:00-13:00"; one row for a simple value.
  final List<String> rows;
}

/// Splits [info] into its parts. Empty for null or blank text.
List<ClinicInfoPart> parseClinicInfo(String? info) {
  if (info == null || info.trim().isEmpty) return const [];
  return [
    for (final part in info.split(' · '))
      if (part.trim().isNotEmpty) _parsePart(part.trim()),
  ];
}

ClinicInfoPart _parsePart(String part) {
  final colon = part.indexOf(': ');
  final label = colon > 0 ? part.substring(0, colon).trim() : null;
  final value = colon > 0 ? part.substring(colon + 2) : part;
  return ClinicInfoPart(
    label: label,
    rows: [
      for (final row in value.split(';'))
        if (row.trim().isNotEmpty) row.trim(),
    ],
  );
}

/// Short day names the backend uses, Monday first (its `doctorList.days`).
const _days = ['Po', 'Ut', 'St', 'Št', 'Pi', 'So', 'Ne'];

final _interval = RegExp(r'(\d{1,2}):(\d{2})\s*[-–]\s*(\d{1,2}):(\d{2})');

bool _isDayRow(String row) => _days.any((day) => row.startsWith('$day '));

/// Today's opening hours: "7:30–15:30" (null when closed today) and whether
/// it is open at that moment (null when the hours are not times, e.g. "po
/// dohode").
typedef OpeningToday = ({String? hours, bool? openNow});

/// Today's hours from the parts of [parseClinicInfo]. Null when the clinic
/// sent no opening hours at all.
OpeningToday? openingToday(List<ClinicInfoPart> parts, DateTime now) {
  final week = parts
      .where((part) => part.rows.isNotEmpty && part.rows.every(_isDayRow))
      .firstOrNull;
  if (week == null) return null;

  final day = _days[now.weekday - 1];
  final row = week.rows.where((row) => row.startsWith('$day ')).firstOrNull;
  if (row == null) return (hours: null, openNow: false);

  final value = row.substring(day.length + 1).trim();
  final intervals = _mergedIntervals(value);
  if (intervals.isEmpty) return (hours: value, openNow: null);

  final nowMinutes = now.hour * 60 + now.minute;
  final open = intervals.any((i) => nowMinutes >= i.start && nowMinutes < i.end);
  return (hours: _formatIntervals(intervals), openNow: open);
}

typedef _Interval = ({int start, int end});

/// The times of [value] in minutes, sorted, with overlapping and touching
/// ones joined: the backend lists "8:00 - 12:30, 12:30 - 14:00, 8:00 -
/// 12:00" for one day, which is 8:00–14:00.
List<_Interval> _mergedIntervals(String value) {
  int minutes(String hour, String minute) => int.parse(hour) * 60 + int.parse(minute);
  final intervals = [
    for (final m in _interval.allMatches(value))
      (start: minutes(m[1]!, m[2]!), end: minutes(m[3]!, m[4]!)),
  ]..sort((a, b) => a.start.compareTo(b.start));

  final merged = <_Interval>[];
  for (final interval in intervals) {
    final last = merged.lastOrNull;
    if (last != null && interval.start <= last.end) {
      merged[merged.length - 1] =
          (start: last.start, end: interval.end > last.end ? interval.end : last.end);
    } else {
      merged.add(interval);
    }
  }
  return merged;
}

String _formatIntervals(List<_Interval> intervals) {
  String time(int minutes) => '${minutes ~/ 60}:${(minutes % 60).toString().padLeft(2, '0')}';
  return intervals.map((i) => '${time(i.start)}–${time(i.end)}').join(', ');
}

/// "Po 8:00 - 12:30, 12:30 - 14:00" as its day ("Po") and hours, joined
/// ("8:00–14:00"). Null for a row that is not a day with times.
({String day, String hours})? splitHoursRow(String row) {
  final space = row.indexOf(' ');
  if (space <= 0) return null;
  final value = row.substring(space + 1).trim();
  final intervals = _mergedIntervals(value);
  if (intervals.isEmpty) return null;
  return (day: row.substring(0, space), hours: _formatIntervals(intervals));
}

/// "0.9 km" from the distance part, or null.
String? distanceOf(List<ClinicInfoPart> parts) => parts
    .expand((part) => part.rows)
    .where((row) => RegExp(r'^\d+([.,]\d+)?\s*km$').hasMatch(row))
    .firstOrNull;

/// Whether [row] is the hours of [now]'s day ("Po 7:30 - 15:30" on a Monday).
bool isTodayRow(String row, DateTime now) => row.startsWith('${_days[now.weekday - 1]} ');

/// "Today 7:30–15:30 · Open now", "Closed today". Open or closed is said in
/// words, not only by a color.
String todayText(OpeningToday today) {
  final hours = today.hours;
  if (hours == null) return 'Closed today';
  return switch (today.openNow) {
    true => 'Today $hours · Open now',
    false => 'Today $hours · Closed now',
    null => 'Today $hours',
  };
}
