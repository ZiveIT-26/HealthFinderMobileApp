import 'package:go_router/go_router.dart';

import 'package:material_ui/material_ui.dart';

import '../../../../core/data/repositories.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/storage/settings_scope.dart';
import '../../../../core/theme/theme.dart';
import '../../data/onboarding_progress.dart';
import '../../../../l10n/app_localizations.dart';

/// "Finish setup · 3" on Home while steps were skipped or postponed. Opens
/// the onboarding in resume mode; hidden once every step is done.
class OnboardingReminder extends StatelessWidget {
  const OnboardingReminder({super.key});

  @override
  Widget build(BuildContext context) {
    // Rebuilds when the progress (a preference) changes.
    final preferences = SettingsScope.of(context);
    final userId = RepositoriesScope.of(context).currentUser.userId;
    if (userId == null) return const SizedBox.shrink();
    final progress = OnboardingStore(preferences).of(userId);
    final left = progress.remaining.length;
    if (!progress.settled || left == 0) return const SizedBox.shrink();

    return Semantics(
      button: true,
      label: AppLocalizations.of(context).onboardingFinishSetupA11y(left),
      excludeSemantics: true,
      child: Material(
        color: AppColors.colorSoft,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: () => context.push(AppRoutes.onboardingResume),
          borderRadius: BorderRadius.circular(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 40),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 6,
                children: [
                  const Icon(
                    Icons.checklist_rounded,
                    size: 18,
                    color: AppColors.colorBrand,
                  ),
                  Text(
                    AppLocalizations.of(context).onboardingFinishSetupChip(left),
                    style: AppTextStyles.label.copyWith(
                      color: AppColors.colorPressed,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
