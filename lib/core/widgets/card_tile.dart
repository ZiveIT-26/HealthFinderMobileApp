import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';
import 'grouped_card.dart';

/// One row of a [GroupedCard]: title, optional subtitle and a trailing
/// widget (switch, value, chevron).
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
    final row = Container(
      constraints: const BoxConstraints(minHeight: GroupedCard.tileMinHeight),
      padding: GroupedCard.tilePadding,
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
                  style: AppTextStyles.label.copyWith(color: titleColor),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: AppTextStyles.body,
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
