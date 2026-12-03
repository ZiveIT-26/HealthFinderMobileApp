import 'package:material_ui/material_ui.dart';

import '../mode/mode_variant.dart';
import '../theme/granny_theme.dart';
import '../theme/theme.dart';

/// Switch in the brand colors.
class AppSwitch extends StatelessWidget {
  const AppSwitch({super.key, required this.value, required this.onChanged});

  final bool value;

  /// Null disables the switch.
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    if (context.isGrannyMode) {
      // As the standard switch, in darker colors: the outline of the off
      // track and the thumb reach 3:1. The state is also seen by the thumb
      // position and size, not only by color.
      return Switch(
        value: value,
        onChanged: onChanged,
        activeTrackColor: GrannyColors.action,
        inactiveTrackColor: GrannyColors.surface,
        inactiveThumbColor: GrannyColors.outline,
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? GrannyColors.action
              : GrannyColors.outline,
        ),
      );
    }
    return Switch(
      value: value,
      onChanged: onChanged,
      activeTrackColor: AppColors.colorBrand,
      inactiveTrackColor: AppColors.colorSoft,
      inactiveThumbColor: AppColors.colorBrand,
      trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
    );
  }
}
