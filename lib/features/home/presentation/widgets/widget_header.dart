import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_icon.dart';

/// Home widget header: title on the left, white button on the right.
class WidgetHeader extends StatelessWidget {
  const WidgetHeader({
    super.key,
    required this.title,
    required this.action,
    this.large = false,
  });

  final String title;
  final Widget action;
  final bool large;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: large ? 60 : 32,
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: large
                  ? AppTextStyles.title.copyWith(fontSize: 28, height: 1.2)
                  : AppTextStyles.title,
            ),
          ),
          action,
        ],
      ),
    );
  }
}

/// White arrow button. Inactive when [onTap] is null.
class WidgetArrowButton extends StatelessWidget {
  const WidgetArrowButton({
    super.key,
    required this.color,
    this.label,
    this.onTap,
    this.tooltip,
    this.large = false,
  });

  final Color color;

  /// Optional text before the arrow, e.g. "3 more".
  final String? label;

  final VoidCallback? onTap;
  final String? tooltip;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final size = large ? 60.0 : 32.0;
    final radius = BorderRadius.circular(large ? 12 : AppRadius.control);
    final icon = SizedBox.square(
      dimension: large ? 44 : 24,
      child: Center(
        child: AppIcon(
          AppIcons.chevronRight,
          size: large ? 30 : 20,
          color: color,
        ),
      ),
    );
    final Widget content;
    if (label == null) {
      content = SizedBox.square(
        dimension: size,
        child: Center(child: icon),
      );
    } else {
      content = SizedBox(
        height: size,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: large ? AppSpacing.m : AppSpacing.s,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.xxs,
            children: [
              Text(
                label!,
                style: AppTextStyles.label.copyWith(
                  color: color,
                  fontSize: large ? 22 : 14,
                ),
              ),
              icon,
            ],
          ),
        ),
      );
    }

    final button = Semantics(
      button: true,
      enabled: onTap != null,
      label: tooltip,
      child: Material(
        color: AppColors.white,
        borderRadius: radius,
        child: InkWell(borderRadius: radius, onTap: onTap, child: content),
      ),
    );
    if (tooltip == null) return button;

    return Tooltip(message: tooltip, excludeFromSemantics: true, child: button);
  }
}
