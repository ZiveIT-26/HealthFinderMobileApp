import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/gradient_surface.dart';

/// Gradient card of the Home screen (Figma "Home · 90%": 9 px padding and
/// 12.6 px corners at 90%, so 10 and 14 at the app's layout scale).
class HomeCard extends StatelessWidget {
  const HomeCard({super.key, required this.background, required this.child});

  static const padding = 10.0;
  static const radius = 14.0;

  final CardBackground background;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GradientSurface(
      background: background,
      padding: const EdgeInsets.all(padding),
      borderRadius: const BorderRadius.all(Radius.circular(radius)),
      child: child,
    );
  }
}
