import 'package:go_router/go_router.dart';

import 'package:material_ui/material_ui.dart';

import '../../core/router/app_routes.dart';
import '../../core/storage/settings_scope.dart';
import '../../core/theme/theme.dart';
import '../../core/widgets/app_button.dart';
import '../../l10n/app_localizations.dart';

/// Figma "02 · Welcome": what the app does, after the language and before
/// sign-in. Shown once per device; "Get started" and "Log in" both lead to
/// Google sign-in (there is no separate account to create).
class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  Future<void> _next(BuildContext context) async {
    await SettingsScope.read(context).setWelcomeSeen(true);
    if (context.mounted) context.go(AppRoutes.login);
  }

  /// Back to the language screen, to change the language.
  void _back(BuildContext context) => context.go(AppRoutes.welcome);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back(context);
      },
      child: _build(context),
    );
  }

  Widget _build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          // Mascot at the top, fading into lilac like the language screen.
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: AspectRatio(
              aspectRatio: 430 / 520,
              child: Image.asset(
                'assets/illustrations/welcome_avatar.png',
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
                excludeFromSemantics: true,
              ),
            ),
          ),
          const Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.fadeStart,
                      AppColors.fadeStart,
                      AppColors.fadeEnd,
                      AppColors.fadeEnd,
                    ],
                    stops: [0, 0.38, 0.55, 1],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            minimum: const EdgeInsets.fromLTRB(24, 16, 24, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => _back(context),
                      icon: const Icon(Icons.arrow_back),
                      color: AppColors.ink,
                      tooltip: AppLocalizations.of(context).settingsLanguage,
                      visualDensity: VisualDensity.compact,
                    ),
                    Expanded(
                      child: Text(
                        'HealthFinder',
                        style: AppTextStyles.title.copyWith(fontSize: 21),
                      ),
                    ),
                    Text(
                      AppLocalizations.of(context).registrationWelcomeKicker,
                      style: AppTextStyles.label.copyWith(
                        color: AppColors.colorPressed,
                        fontSize: 13,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  AppLocalizations.of(context).registrationIntroTitle,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.heroName.copyWith(fontSize: 27),
                ),
                const SizedBox(height: 10),
                Text(
                  AppLocalizations.of(context).registrationIntroSubtitle,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.label.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 22),
                _Benefit(
                  icon: Icons.add,
                  title: AppLocalizations.of(context).registrationIntroCareTitle,
                  text: AppLocalizations.of(context).registrationIntroCareText,
                ),
                const SizedBox(height: 10),
                _Benefit(
                  icon: Icons.check,
                  title: AppLocalizations.of(context).registrationIntroMedsTitle,
                  text: AppLocalizations.of(context).registrationIntroMedsText,
                ),
                const SizedBox(height: 22),
                Text(
                  AppLocalizations.of(context).registrationIntroSetupHint,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body.copyWith(
                    fontSize: 15,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 10),
                AppButton.text(
                  AppLocalizations.of(context).registrationGetStarted,
                  size: AppButtonSize.large,
                  expanded: true,
                  onTap: () => _next(context),
                ),
                TextButton(
                  onPressed: () => _next(context),
                  child: Text(
                    AppLocalizations.of(context).registrationHaveAccountLogIn,
                    style: AppTextStyles.label.copyWith(fontSize: 15),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// White card with a round icon, a title and a sentence.
class _Benefit extends StatelessWidget {
  const _Benefit({required this.icon, required this.title, required this.text});

  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        spacing: 12,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: const BoxDecoration(
              color: AppColors.colorSoft,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 18, color: AppColors.colorPressed),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(
                  title,
                  style: AppTextStyles.label.copyWith(fontSize: 15.5),
                ),
                Text(text, style: AppTextStyles.body.copyWith(fontSize: 13.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
