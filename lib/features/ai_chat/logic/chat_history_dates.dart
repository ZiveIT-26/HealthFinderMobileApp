/// Dates of the chats history: groups ("Today", "November") and the time of
/// a chat. Shared by the history drawer and the granny history page.
library;

import '../data/models/chat_cache.dart';

const _months = [
  'January', 'February', 'March', 'April', 'May', 'June', 'July',
  'August', 'September', 'October', 'November', 'December',
];

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

int _daysAgo(DateTime date, DateTime now) => _day(now).difference(_day(date)).inDays;

String _clock(DateTime date) =>
    '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';

/// Today · Yesterday · month (this year) · month + year (older).
String chatGroupLabel(DateTime date, DateTime now) {
  final days = _daysAgo(date, now);
  if (days == 0) return 'Today';
  if (days == 1) return 'Yesterday';
  final month = _months[date.month - 1];
  return date.year == now.year ? month : '$month ${date.year}';
}

/// Today / yesterday: "12:40"; this year: "16 Nov"; older: "12 Dec 2025".
String chatShortTime(DateTime date, DateTime now) {
  if (_daysAgo(date, now) <= 1) return _clock(date);
  final short = '${date.day} ${_months[date.month - 1].substring(0, 3)}';
  return date.year == now.year ? short : '$short ${date.year}';
}

/// Full words, nothing abbreviated: "Today at 12:40", "16 November 2026".
String chatLongTime(DateTime date, DateTime now) {
  final days = _daysAgo(date, now);
  if (days == 0) return 'Today at ${_clock(date)}';
  if (days == 1) return 'Yesterday at ${_clock(date)}';
  return '${date.day} ${_months[date.month - 1]} ${date.year}';
}

/// Chats (newest first) cut into groups with equal [chatGroupLabel].
List<({String label, List<Chat> chats})> groupChatsByDate(
  List<Chat> chats,
  DateTime now,
) {
  final groups = <({String label, List<Chat> chats})>[];
  for (final chat in chats) {
    final label = chatGroupLabel(chat.createdAt, now);
    if (groups.isEmpty || groups.last.label != label) {
      groups.add((label: label, chats: [chat]));
    } else {
      groups.last.chats.add(chat);
    }
  }
  return groups;
}

/// Chats whose title contains [query], ignoring case.
List<Chat> filterChats(List<Chat> chats, String query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return chats;
  return chats.where((c) => (c.title ?? '').toLowerCase().contains(q)).toList();
}
