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
  final intervals = _interval.allMatches(value).toList();
  if (intervals.isEmpty) return (hours: value, openNow: null);

  int minutes(String hour, String minute) => int.parse(hour) * 60 + int.parse(minute);
  final nowMinutes = now.hour * 60 + now.minute;
  final open = intervals.any((m) =>
      nowMinutes >= minutes(m[1]!, m[2]!) && nowMinutes < minutes(m[3]!, m[4]!));
  return (
    hours: intervals.map((m) => '${m[1]}:${m[2]}–${m[3]}:${m[4]}').join(', '),
    openNow: open,
  );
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
