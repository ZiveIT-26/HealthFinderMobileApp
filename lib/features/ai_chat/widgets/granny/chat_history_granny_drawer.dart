import 'package:material_ui/material_ui.dart';

import '../../../../core/mode/reduced_motion.dart';
import '../../../../core/theme/granny_theme.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/design_scale.dart';
import '../../../../core/widgets/granny/granny_button.dart';
import '../../../../core/widgets/granny/granny_layout.dart';
import '../../../../core/widgets/granny/granny_tappable.dart';
import '../../../../core/widgets/granny/granny_text_field.dart';
import '../../data/models/chat_cache.dart';
import '../../logic/chat_history_dates.dart';

/// Slides the chats history in from the left, as the standard drawer. The
/// slide is off when the system turns animations off.
Future<void> showChatHistoryGrannyDrawer(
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
    transitionDuration: context.motion(const Duration(milliseconds: 250)),
    pageBuilder: (context, _, _) => Align(
      alignment: Alignment.centerLeft,
      child: ChatHistoryGrannyDrawer(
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

/// Chats history, granny variant of the drawer: same parts (title, close,
/// new chat, search, chats by date) at granny size.
class ChatHistoryGrannyDrawer extends StatefulWidget {
  const ChatHistoryGrannyDrawer({
    super.key,
    required this.chats,
    required this.onNewChat,
    required this.onOpenChat,
  });

  final Stream<List<Chat>> chats;
  final VoidCallback onNewChat;
  final ValueChanged<Chat> onOpenChat;

  @override
  State<ChatHistoryGrannyDrawer> createState() => _ChatHistoryGrannyDrawerState();
}

class _ChatHistoryGrannyDrawerState extends State<ChatHistoryGrannyDrawer> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // As the standard drawer: 371 of 430, the chat stays visible behind.
    final width = MediaQuery.sizeOf(context).width * 371 / 430;

    return Material(
      type: MaterialType.transparency,
      child: Container(
        width: width,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppGradients.historyDrawer,
          borderRadius: BorderRadius.horizontal(right: Radius.circular(AppRadius.card)),
        ),
        child: SafeArea(
          right: false,
          child: UnscaledText(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                GrannyPageHeader(
                  title: 'Chats',
                  action: GrannyIconButton(
                    icon: const AppIcon(AppIcons.close),
                    tooltip: 'Close',
                    variant: GrannyButtonVariant.outlined,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                ),
                Expanded(
                  child: ListenableBuilder(
                    listenable: _search,
                    builder: (context, _) => StreamBuilder<List<Chat>>(
                      stream: widget.chats,
                      builder: (context, snapshot) => _list(snapshot),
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

  /// One scroll for the actions and the chats, so at large text sizes the
  /// list never gets squeezed under a fixed top part.
  Widget _list(AsyncSnapshot<List<Chat>> snapshot) {
    final now = DateTime.now();
    final query = _search.text.trim();
    final chats = filterChats(snapshot.data ?? const [], query);
    final groups = groupChatsByDate(chats, now);

    final note = !snapshot.hasData || chats.isNotEmpty
        ? null
        : query.isEmpty
            ? 'No chats yet'
            : 'No chats match “$query”';

    return ListView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.fromLTRB(
        GrannySizes.screen,
        GrannySizes.gapSmall,
        GrannySizes.screen,
        GrannySizes.screen,
      ),
      children: [
        GrannyButton(
          label: 'New chat',
          icon: const AppIcon(AppIcons.plus),
          onTap: widget.onNewChat,
        ),
        const SizedBox(height: GrannySizes.gap),
        GrannyTextField(
          controller: _search,
          label: 'Search chats',
          showLabel: false,
          hint: 'Search chats',
          textInputAction: TextInputAction.search,
        ),
        const SizedBox(height: GrannySizes.gap),
        if (note != null)
          Semantics(liveRegion: true, child: Text(note, style: GrannyTextStyles.body)),
        for (final group in groups) ...[
          Padding(
            padding: const EdgeInsets.only(top: GrannySizes.gapSmall, bottom: GrannySizes.gapSmall),
            child: Semantics(
              header: true,
              child: Text(group.label, style: GrannyTextStyles.label.copyWith(color: GrannyColors.text)),
            ),
          ),
          for (final chat in group.chats)
            Padding(
              padding: const EdgeInsets.only(bottom: GrannySizes.gapSmall),
              child: _ChatRow(chat: chat, now: now, onTap: () => widget.onOpenChat(chat)),
            ),
        ],
      ],
    );
  }
}

/// A chat: the standard white row, its title (up to two lines) and the time.
class _ChatRow extends StatelessWidget {
  const _ChatRow({required this.chat, required this.now, required this.onTap});

  final Chat chat;
  final DateTime now;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final title = chat.title ?? 'New chat';
    final time = chatShortTime(chat.createdAt, now);

    return Semantics(
      button: true,
      // Full words for screen readers: "Today at 12:40", not "12:40".
      label: '$title, ${chatLongTime(chat.createdAt, now)}',
      excludeSemantics: true,
      child: GrannyTappable(
        onTap: onTap,
        color: GrannyColors.surface,
        borderRadius: GrannySizes.fieldRadius,
        minHeight: 56,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: GrannySizes.gapSmall + 4,
          children: [
            Expanded(
              child: Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GrannyTextStyles.label,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(time, style: GrannyTextStyles.meta),
            ),
          ],
        ),
      ),
    );
  }
}
