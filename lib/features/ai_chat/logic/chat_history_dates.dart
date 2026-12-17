/// Dates of the chats history: groups ("Today", "November") and the time of
/// a chat, in the language of [AppLocalizations]. Shared by the history
/// drawer and the granny history page.
library;

import 'package:intl/intl.dart';

import '../../../l10n/app_localizations.dart';
import '../data/models/chat_cache.dart';

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

int _daysAgo(DateTime date, DateTime now) => _day(now).difference(_day(date)).inDays;

/// Today · Yesterday · month (this year) · month + year (older).
String chatGroupLabel(DateTime date, DateTime now, AppLocalizations l10n) {
  final days = _daysAgo(date, now);
  if (days == 0) return l10n.commonToday;
  if (days == 1) return l10n.commonYesterday;
  final locale = l10n.localeName;
  final format = date.year == now.year
      ? DateFormat.LLLL(locale)
      : DateFormat.yMMMM(locale);
  return toBeginningOfSentenceCase(format.format(date), locale)!;
}

/// Today / yesterday: "12:40"; this year: "Nov 16"; older: "Dec 12, 2025"
/// (the order and month names follow the language).
String chatShortTime(DateTime date, DateTime now, AppLocalizations l10n) {
  final locale = l10n.localeName;
  if (_daysAgo(date, now) <= 1) return DateFormat.Hm(locale).format(date);
  final format = date.year == now.year
      ? DateFormat.MMMd(locale)
      : DateFormat.yMMMd(locale);
  return format.format(date);
}

/// Full words, nothing abbreviated: "Today at 12:40", "November 16, 2026".
String chatLongTime(DateTime date, DateTime now, AppLocalizations l10n) {
  final locale = l10n.localeName;
  final days = _daysAgo(date, now);
  if (days == 0) return l10n.chatTodayAt(DateFormat.Hm(locale).format(date));
  if (days == 1) return l10n.chatYesterdayAt(DateFormat.Hm(locale).format(date));
  return DateFormat.yMMMMd(locale).format(date);
}

/// Chats (newest first) cut into groups with equal [chatGroupLabel].
List<({String label, List<Chat> chats})> groupChatsByDate(
  List<Chat> chats,
  DateTime now,
  AppLocalizations l10n,
) {
  final groups = <({String label, List<Chat> chats})>[];
  for (final chat in chats) {
    final label = chatGroupLabel(chat.createdAt, now, l10n);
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
