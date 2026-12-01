import 'package:material_ui/material_ui.dart';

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

  final IconData icon;
  final Color color;
  final VoidCallback? onTap;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.all(Radius.circular(AppRadius.field));
    Widget tile = Material(
      color: color,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: SizedBox.square(
          dimension: size,
          child: Icon(icon, size: 20, color: AppColors.colorBrand),
        ),
      ),
    );
    if (tooltip case final tooltip?) {
      tile = Tooltip(message: tooltip, child: tile);
    }
    return tile;
  }
}
