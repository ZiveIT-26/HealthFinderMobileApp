import 'package:material_ui/material_ui.dart';

import '../mode/mode_variant.dart';
import '../theme/theme.dart';

/// 44 x 44 rounded square with a 20 px icon: the profile menu icons, the
/// emergency card badge and the sign-out button share it, so they look the
/// same. With [onTap] it is a button.
class IconTile extends StatelessWidget {
  const IconTile(
    this.icon, {
    super.key,
    this.color = AppColors.white,
    this.onTap,
    this.tooltip,
  });

  static const size = 44.0;

  /// In granny mode: the 48 px target of the granny screens.
  static const grannySize = 48.0;

  final IconData icon;
  final Color color;
  final VoidCallback? onTap;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.all(Radius.circular(AppRadius.field));
    final granny = context.isGrannyMode;
    Widget tile = Material(
      color: color,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: SizedBox.square(
          dimension: granny ? grannySize : size,
          // Dark brand in granny mode: 7:1 on the soft tiles.
          child: Icon(
            icon,
            size: granny ? 24 : 20,
            color: granny ? AppColors.colorPressed : AppColors.colorBrand,
          ),
        ),
      ),
    );
    if (tooltip case final tooltip?) {
      tile = Tooltip(message: tooltip, child: tile);
    }
    return tile;
  }
}
