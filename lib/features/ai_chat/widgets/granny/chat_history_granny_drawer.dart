import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/granny_theme.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/design_scale.dart';
import '../../../../core/widgets/granny/granny_button.dart';
import '../../../../core/widgets/granny/granny_layout.dart';
import '../../../../core/widgets/granny/granny_tappable.dart';
import '../../../../core/widgets/granny/granny_text_field.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/chat_cache.dart';
import '../../logic/chat_history_dates.dart';

/// Chats history, granny variant of the drawer: same parts (title, close,
/// new chat, search, chats by date) at granny size. Opened by
/// `showChatHistoryDrawer` in granny mode.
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
    final l10n = AppLocalizations.of(context);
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
                  title: l10n.chatHistoryTitle,
                  action: GrannyIconButton(
                    icon: const AppIcon(AppIcons.close),
                    tooltip: l10n.commonClose,
                    // As in Figma: white cross on the brand button.
                    variant: GrannyButtonVariant.filled,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                ),
                Expanded(
                  child: ListenableBuilder(
                    listenable: _search,
                    builder: (context, _) => StreamBuilder<List<Chat>>(
                      stream: widget.chats,
                      builder: (context, snapshot) => _list(l10n, snapshot),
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
  Widget _list(AppLocalizations l10n, AsyncSnapshot<List<Chat>> snapshot) {
    final now = DateTime.now();
    final query = _search.text.trim();
    final chats = filterChats(snapshot.data ?? const [], query);
    final groups = groupChatsByDate(chats, now, l10n);

    final note = !snapshot.hasData || chats.isNotEmpty
        ? null
        : query.isEmpty
            ? l10n.chatHistoryEmpty
            : l10n.chatHistoryNoMatch(query);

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
          label: l10n.chatNewChat,
          icon: const AppIcon(AppIcons.plus),
          onTap: widget.onNewChat,
        ),
        const SizedBox(height: GrannySizes.gap),
        GrannyTextField(
          controller: _search,
          label: l10n.chatHistorySearchHint,
          showLabel: false,
          hint: l10n.chatHistorySearchHint,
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
    final l10n = AppLocalizations.of(context);
    final title = chat.title ?? l10n.chatNewChat;
    final time = chatShortTime(chat.createdAt, now, l10n);

    return Semantics(
      button: true,
      // Full words for screen readers: "Today at 12:40", not "12:40".
      label: '$title, ${chatLongTime(chat.createdAt, now, l10n)}',
      excludeSemantics: true,
      child: GrannyTappable(
        onTap: onTap,
        color: GrannyColors.surface,
        borderRadius: GrannySizes.fieldRadius,
        minHeight: GrannySizes.row,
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
