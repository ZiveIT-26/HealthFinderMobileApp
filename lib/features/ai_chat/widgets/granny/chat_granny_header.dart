import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/granny_theme.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/granny/granny_button.dart';
import '../../../../core/widgets/granny/granny_layout.dart';
import '../../../../core/widgets/granny/granny_tappable.dart';

/// Granny chat header, the standard layout at a larger size: history
/// button, title with the location line under it, "new chat" button.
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

  /// Where to search, e.g. "Near home"; null shows the title only.
  final String? location;
  final VoidCallback? onLocationTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: GrannySizes.screen,
        vertical: GrannySizes.gapSmall,
      ),
      child: Row(
        spacing: GrannySizes.gapSmall + 4,
        children: [
          GrannyIconButton(
            icon: const AppIcon(AppIcons.history),
            tooltip: 'Chats history',
            variant: GrannyButtonVariant.filled,
            onTap: onHistory,
          ),
          Expanded(child: _titleAndLocation()),
          GrannyIconButton(
            icon: const AppIcon(AppIcons.plus),
            tooltip: 'New chat',
            variant: GrannyButtonVariant.filled,
            onTap: onNewChat,
          ),
        ],
      ),
    );
  }

  Widget _titleAndLocation() {
    const title = GrannyHeading('HealthFinder AI');
    final location = this.location;
    if (location == null) return title;

    final line = Row(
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
        if (onLocationTap != null)
          const Icon(Icons.keyboard_arrow_down, size: 24, color: GrannyColors.action),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title,
        Semantics(
          button: true,
          label: 'Where to search: $location. Change',
          excludeSemantics: true,
          child: GrannyTappable(
            onTap: onLocationTap,
            minWidth: 0,
            child: Align(alignment: Alignment.centerLeft, widthFactor: 1, child: line),
          ),
        ),
      ],
    );
  }
}
