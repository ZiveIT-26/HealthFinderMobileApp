import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

/// Switch in the brand colors.
class AppSwitch extends StatelessWidget {
  const AppSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.inactiveTrackColor = AppColors.colorSoft,
  });

  final bool value;

  /// Track when off; use white on a soft purple background.
  final Color inactiveTrackColor;

  /// Null disables the switch.
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: value,
      onChanged: onChanged,
      activeTrackColor: AppColors.colorBrand,
      inactiveTrackColor: inactiveTrackColor,
      inactiveThumbColor: AppColors.colorBrand,
      trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
    );
  }
}
