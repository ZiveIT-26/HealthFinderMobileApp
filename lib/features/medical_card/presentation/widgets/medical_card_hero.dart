import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/gradient_surface.dart';

/// "Emergency Health Information" card with a shield emblem.
///
/// With [onTap] it is a shortcut to the medical card (on the profile tab).
class MedicalCardHero extends StatelessWidget {
  const MedicalCardHero({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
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
                Text('HEALTHFINDER · EMERGENCY CARD', style: AppTextStyles.cardKicker),
                const SizedBox(height: AppSpacing.m),
                Text('Emergency Health Information', style: AppTextStyles.heroTitle),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  'Important information you can keep in one place.',
                  style: AppTextStyles.body,
                ),
              ],
            ),
          ),
          // Same size as the icon tiles of the profile menu rows.
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.78),
              borderRadius: BorderRadius.circular(AppRadius.field),
            ),
            child: const Icon(Icons.shield_outlined, size: 20, color: AppColors.colorBrand),
          ),
        ],
      ),
    );
  }
}
