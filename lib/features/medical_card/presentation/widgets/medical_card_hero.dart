import 'package:material_ui/material_ui.dart';

import '../../../../core/mode/mode_variant.dart';
import '../../../../core/theme/granny_theme.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/gradient_surface.dart';
import '../../../../core/widgets/icon_tile.dart';

/// "Emergency Health Information" card with a shield emblem.
///
/// With [onTap] it is a shortcut to the medical card (on the profile tab).
class MedicalCardHero extends StatelessWidget {
  const MedicalCardHero({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final granny = context.isGrannyMode;
    // Same gradient as the chat history drawer.
    return GradientSurface(
      background: const CardBackground(base: AppGradients.historyDrawer),
      padding: const EdgeInsets.all(AppSpacing.l),
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.m,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (granny)
                  // No tracked capitals in granny mode; dark brand, 7:1.
                  Text(
                    'Emergency card',
                    style: GrannyTextStyles.label.copyWith(color: GrannyColors.actionOnSoft),
                  )
                else
                  Text('HEALTHFINDER · EMERGENCY CARD', style: AppTextStyles.cardKicker),
                const SizedBox(height: AppSpacing.m),
                Semantics(
                  header: true,
                  child: Text(
                    'Emergency Health Information',
                    style: granny ? GrannyTextStyles.heading : AppTextStyles.heroTitle,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  'Important information you can keep in one place.',
                  style: granny ? GrannyTextStyles.body : AppTextStyles.body,
                ),
              ],
            ),
          ),
          // Same tile as the sign-out button and the profile menu icons.
          const IconTile(Icons.shield_outlined),
        ],
      ),
    );
  }
}
