import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/granny_theme.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/granny/granny_button.dart';
import '../../../../core/widgets/granny/granny_tappable.dart';
import '../../../../l10n/app_localizations.dart';

/// Granny chat header, the standard layout at a larger size: history
/// button, title and "new chat" button in one row, centered on each other;
/// where the assistant searches on a line below, under the title.
class ChatGrannyHeader extends StatelessWidget {
  const ChatGrannyHeader({
    super.key,
    required this.onHistory,
    this.onNewChat,
    this.location,
    this.onLocationTap,
  });

  final VoidCallback onHistory;

  /// Null disables the button (empty chat, or a reply is streaming).
  final VoidCallback? onNewChat;

  /// Where to search, e.g. "Near home"; null hides the line.
  final String? location;
  final VoidCallback? onLocationTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final location = this.location;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: GrannySizes.screen,
        vertical: GrannySizes.gapSmall,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            spacing: GrannySizes.gapSmall + 4,
            children: [
              GrannyIconButton(
                icon: const AppIcon(AppIcons.history),
                tooltip: l10n.chatHeaderHistory,
                variant: GrannyButtonVariant.filled,
                onTap: onHistory,
              ),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text('HealthFinder AI', style: GrannyTextStyles.headerTitle),
                ),
              ),
              GrannyIconButton(
                icon: const AppIcon(AppIcons.plus),
                tooltip: l10n.chatNewChat,
                variant: GrannyButtonVariant.filled,
                onTap: onNewChat,
              ),
            ],
          ),
          if (location != null)
            Padding(
              // Under the title, past the history button.
              padding: const EdgeInsets.only(left: GrannySizes.target + GrannySizes.gapSmall),
              child: Align(
                alignment: Alignment.centerLeft,
                child: _LocationLine(location: location, onTap: onLocationTap),
              ),
            ),
        ],
      ),
    );
  }
}

/// "Near home ▾": where the assistant searches, a control to change it.
class _LocationLine extends StatelessWidget {
  const _LocationLine({required this.location, this.onTap});

  final String location;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: AppLocalizations.of(context).chatHeaderLocationSemantics(location),
      excludeSemantics: true,
      child: GrannyTappable(
        onTap: onTap,
        minWidth: 0,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 4,
          children: [
            const Icon(Icons.location_on_outlined, size: 20, color: GrannyColors.action),
            Flexible(
              child: Text(
                location,
                style: GrannyTextStyles.meta.copyWith(
                  fontWeight: FontWeight.w600,
                  color: GrannyColors.action,
                ),
              ),
            ),
            // The arrow says it is a control, not only the color.
            if (onTap != null)
              const Icon(Icons.keyboard_arrow_down, size: 24, color: GrannyColors.action),
          ],
        ),
      ),
    );
  }
}
