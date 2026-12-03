import 'package:material_ui/material_ui.dart';

import '../mode/mode_variant.dart';
import '../theme/granny_theme.dart';
import '../theme/theme.dart';
import 'grouped_card.dart';

/// One row of a [GroupedCard]: title, optional subtitle and a trailing
/// widget (switch, value, chevron). Larger text and row in granny mode.
class CardTile extends StatelessWidget {
  const CardTile({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.enabled = true,
    this.titleColor,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  /// Dims the row and ignores taps.
  final bool enabled;

  /// Overrides the title color, e.g. for a destructive action.
  final Color? titleColor;

  @override
  Widget build(BuildContext context) {
    final granny = context.isGrannyMode;
    final titleStyle = granny ? GrannyTextStyles.strong : AppTextStyles.label;
    final subtitleStyle = granny
        ? GrannyTextStyles.body.copyWith(color: GrannyColors.text)
        : AppTextStyles.body;
    final row = Container(
      constraints: BoxConstraints(
        minHeight: granny ? GrannySizes.control + 8 : GroupedCard.tileMinHeight,
      ),
      padding: granny
          ? const EdgeInsets.symmetric(horizontal: GrannySizes.gap, vertical: 14)
          : GroupedCard.tilePadding,
      child: Row(
        spacing: AppSpacing.m,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xxs,
              children: [
                Text(
                  title,
                  style: titleStyle.copyWith(color: titleColor),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: subtitleStyle,
                  ),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );

    return Opacity(
      opacity: enabled ? 1 : 0.5,
      child: IgnorePointer(
        ignoring: !enabled,
        child: onTap == null ? row : InkWell(onTap: onTap, child: row),
      ),
    );
  }
}
