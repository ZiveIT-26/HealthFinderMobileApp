import 'package:material_ui/material_ui.dart';

import '../../../../core/mode/mode_variant.dart';
import '../../../../core/theme/granny_theme.dart';
import '../../../../l10n/app_localizations.dart';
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
    final l10n = AppLocalizations.of(context);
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
                    l10n.medicalHeroKickerGranny,
                    style: GrannyTextStyles.label.copyWith(color: GrannyColors.actionOnSoft),
                  )
                else
                  Text(l10n.medicalHeroKicker, style: AppTextStyles.cardKicker),
                const SizedBox(height: AppSpacing.m),
                Semantics(
                  header: true,
                  child: Text(
                    l10n.medicalHeroTitle,
                    style: granny ? GrannyTextStyles.heading : AppTextStyles.heroTitle,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  l10n.medicalHeroBody,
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
