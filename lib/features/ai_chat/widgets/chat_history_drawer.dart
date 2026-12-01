import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/design_scale.dart';
import '../../../core/widgets/form_fields.dart';
import '../data/models/chat_cache.dart';

/// Slides the chats history in from the left (Figma "Chat · History drawer").
Future<void> showChatHistoryDrawer(
  BuildContext context, {
  required Stream<List<Chat>> chats,
  required VoidCallback onNewChat,
  required ValueChanged<Chat> onOpenChat,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close chats',
    barrierColor: const Color(0x5923262D),
    transitionDuration: const Duration(milliseconds: 250),
    pageBuilder: (context, _, _) => Align(
      alignment: Alignment.centerLeft,
      child: ChatHistoryDrawer(
        chats: chats,
        onNewChat: () {
          Navigator.of(context).pop();
          onNewChat();
        },
        onOpenChat: (chat) {
          Navigator.of(context).pop();
          onOpenChat(chat);
        },
      ),
    ),
    transitionBuilder: (context, animation, _, child) => SlideTransition(
      position: Tween(begin: const Offset(-1, 0), end: Offset.zero)
          .chain(CurveTween(curve: Curves.easeOutCubic))
          .animate(animation),
      child: child,
    ),
  );
}

/// Chats history: new chat, search and chats grouped by date.
class ChatHistoryDrawer extends StatefulWidget {
  const ChatHistoryDrawer({
    super.key,
    required this.chats,
    required this.onNewChat,
    required this.onOpenChat,
  });

  final Stream<List<Chat>> chats;
  final VoidCallback onNewChat;
  final ValueChanged<Chat> onOpenChat;

  @override
  State<ChatHistoryDrawer> createState() => _ChatHistoryDrawerState();
}

class _ChatHistoryDrawerState extends State<ChatHistoryDrawer> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Figma: 371 of 430, so the chat stays visible behind the scrim.
    final width = MediaQuery.sizeOf(context).width * 371 / 430;

    return Material(
      type: MaterialType.transparency,
      child: Container(
        width: width,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppGradients.historyDrawer,
          borderRadius: BorderRadius.horizontal(right: Radius.circular(AppRadius.card)),
          boxShadow: [
            BoxShadow(color: Color(0x2E23262D), offset: Offset(8, 0), blurRadius: 32),
          ],
        ),
        child: SafeArea(
          right: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.l, AppSpacing.m, AppSpacing.l, AppSpacing.l),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.l,
              children: [
                Row(
                  children: [
                    Expanded(child: Text('Chats', style: AppTextStyles.chatHeaderTitle)),
                    AppButton.icon(
                      const AppIcon(AppIcons.close),
                      size: AppButtonSize.compact,
                      tooltip: 'Close',
                      onTap: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                AppButton.text(
                  'New chat',
                  leading: const AppIcon(AppIcons.plus),
                  size: AppButtonSize.compact,
                  expanded: true,
                  onTap: widget.onNewChat,
                ),
                _SearchField(controller: _search),
                Expanded(
                  child: ListenableBuilder(
                    listenable: _search,
                    builder: (context, _) => StreamBuilder<List<Chat>>(
                      stream: widget.chats,
                      builder: (context, snapshot) => _ChatList(
                        chats: _filter(snapshot.data ?? const []),
                        loading: !snapshot.hasData,
                        onOpenChat: widget.onOpenChat,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Chat> _filter(List<Chat> chats) {
    final query = _search.text.trim().toLowerCase();
    if (query.isEmpty) return chats;
    return chats
        .where((c) => (c.title ?? '').toLowerCase().contains(query))
        .toList();
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: FieldStyle.actionPadding,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.field),
      ),
      child: Row(
        spacing: AppSpacing.s,
        children: [
          Expanded(
            child: UnscaledText(
              child: TextField(
                controller: controller,
                style: AppTextStyles.body.copyWith(color: AppColors.ink),
                cursorColor: AppColors.actionPurple,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration.collapsed(
                  hintText: 'Search chats',
                  hintStyle: AppTextStyles.body,
                ),
              ),
            ),
          ),
          const SizedBox.square(
            dimension: 36,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.actionPurple,
                borderRadius: BorderRadius.all(Radius.circular(AppRadius.control)),
              ),
              child: AppIcon(AppIcons.search, size: 20, color: AppColors.textOnAction),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatList extends StatelessWidget {
  const _ChatList({
    required this.chats,
    required this.loading,
    required this.onOpenChat,
  });

  final List<Chat> chats;
  final bool loading;
  final ValueChanged<Chat> onOpenChat;

  @override
  Widget build(BuildContext context) {
    if (loading) return const SizedBox.shrink();
    if (chats.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(left: AppSpacing.xxs),
        child: Text('No chats yet', style: AppTextStyles.body),
      );
    }

    // Chats come newest first, so equal labels are next to each other.
    final now = DateTime.now();
    final groups = <({String label, List<Chat> chats})>[];
    for (final chat in chats) {
      final label = _groupLabel(chat.createdAt, now);
      if (groups.isEmpty || groups.last.label != label) {
        groups.add((label: label, chats: [chat]));
      } else {
        groups.last.chats.add(chat);
      }
    }

    return ListView.separated(
      padding: EdgeInsets.zero,
      itemCount: groups.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.l),
      itemBuilder: (context, index) {
        final group = groups[index];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: AppSpacing.xxs, top: AppSpacing.xxs),
              child: Text(
                group.label,
                style: AppTextStyles.chatRowTitle.copyWith(color: AppColors.secondaryText),
              ),
            ),
            for (final chat in group.chats)
              _ChatRow(chat: chat, now: now, onTap: () => onOpenChat(chat)),
          ],
        );
      },
    );
  }
}

class _ChatRow extends StatelessWidget {
  const _ChatRow({required this.chat, required this.now, required this.onTap});

  final Chat chat;
  final DateTime now;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.field);
    return Material(
      color: AppColors.white,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.card, vertical: AppSpacing.m),
          child: Row(
            spacing: AppSpacing.m,
            children: [
              Expanded(
                child: Text(
                  chat.title ?? 'New chat',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.chatRowTitle,
                ),
              ),
              Text(_time(chat.createdAt, now), style: AppTextStyles.meta),
            ],
          ),
        ),
      ),
    );
  }
}

const _months = [
  'January', 'February', 'March', 'April', 'May', 'June', 'July',
  'August', 'September', 'October', 'November', 'December',
];

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// Today · Yesterday · month (this year) · month + year (older).
String _groupLabel(DateTime date, DateTime now) {
  final days = _day(now).difference(_day(date)).inDays;
  if (days == 0) return 'Today';
  if (days == 1) return 'Yesterday';
  final month = _months[date.month - 1];
  return date.year == now.year ? month : '$month ${date.year}';
}

/// Today / yesterday: "12:40"; this year: "16 Nov"; older: "12 Dec 2025".
String _time(DateTime date, DateTime now) {
  final days = _day(now).difference(_day(date)).inDays;
  if (days <= 1) {
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
  final short = '${date.day} ${_months[date.month - 1].substring(0, 3)}';
  return date.year == now.year ? short : '$short ${date.year}';
}
