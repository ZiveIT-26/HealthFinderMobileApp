import 'package:flutter/foundation.dart';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/auth/auth_controller.dart';
import '../../../../core/auth/auth_user.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/storage/consent_versions.dart';
import '../../../../core/storage/settings_scope.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../onboarding/data/onboarding_progress.dart';
import '../../../onboarding/presentation/widgets/onboarding_controls.dart';
import '../../../onboarding/presentation/widgets/onboarding_layout.dart';

/// Step 1 of the first launch (Figma "02a · Sign in with Google", variants
/// A1/A2): what the app gets from Google, and the terms. The Google button
/// stays disabled until the terms are accepted; a returning user on this
/// device has them ticked already.
///
/// The router leaves this screen by itself once [authController] reports a
/// signed-in user.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _busy = false;
  bool? _agreed;

  /// Shown in the form (a snack bar would cover the sign-in buttons).
  String? _error;

  bool get agreed =>
      _agreed ?? SettingsScope.read(context).hasAcceptedCurrentTerms;

  Future<void> _run(Future<void> Function() signIn) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    // Recorded on the device now; AccountService copies it to the account.
    final preferences = SettingsScope.read(context);
    if (!preferences.hasAcceptedCurrentTerms) {
      await preferences.setTermsAcceptedVersion(ConsentVersions.terms);
    }
    debugPrint('Sign-in started');
    try {
      await signIn();
      debugPrint('Sign-in finished, signed in: ${authController.isSignedIn}');
    } on AuthException catch (e) {
      debugPrint('Sign-in failed: $e');
      _showError(e.text);
    } catch (e) {
      debugPrint('Sign-in error: $e');
      _showError((l10n) => l10n.authLoginUnknownError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _showError(String Function(AppLocalizations l10n) message) {
    if (!mounted) return;
    setState(() => _error = message(AppLocalizations.of(context)));
  }

  @override
  Widget build(BuildContext context) {
    final agreed = this.agreed;
    final link = TextStyle(
      color: AppColors.colorPressed,
      fontWeight: FontWeight.w600,
    );
    return OnboardingLayout(
      section: OnboardingSection.account,
      kicker: AppLocalizations.of(context).onboardingStepKicker(1, AppLocalizations.of(context).authLoginAccountSection),
      title: AppLocalizations.of(context).authLoginTitle,
      description: AppLocalizations.of(context).authLoginDescription,
      onBack: () => context.go(AppRoutes.intro),
      primary: GoogleSignInButton(
        busy: _busy,
        onTap: agreed && !_busy
            ? () => _run(authController.signInWithGoogle)
            : null,
      ),
      footnote: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (kDebugMode) ...[
            const SizedBox(height: 4),
            AppButton.text(
              'Test login (debug only)',
              variant: AppButtonVariant.soft,
              size: AppButtonSize.large,
              expanded: true,
              onTap: agreed && !_busy
                  ? () => _run(authController.signInForTesting)
                  : null,
            ),
            AppButton.text(
              'Test login, empty profile (debug only)',
              variant: AppButtonVariant.soft,
              size: AppButtonSize.small,
              expanded: true,
              backgroundColor: Colors.transparent,
              onTap: agreed && !_busy
                  ? () => _run(
                      () => authController.signInForTesting(emptyProfile: true),
                    )
                  : null,
            ),
          ],
          const SizedBox(height: 6),
          OnboardingLayout.note(AppLocalizations.of(context).authLoginSignOutAnyTime),
        ],
      ),
      children: [
        OnboardingInfo(
          title: AppLocalizations.of(context).authLoginWhatAppGetsTitle,
          text: AppLocalizations.of(context).authLoginWhatAppGetsText,
        ),
        const SizedBox(height: 16),
        OnboardingCheckbox(
          value: agreed,
          onChanged: _busy ? (_) {} : (v) => setState(() => _agreed = v),
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(text: AppLocalizations.of(context).authLoginConsentStart),
                TextSpan(text: AppLocalizations.of(context).authLoginTermsOfService, style: link),
                TextSpan(text: AppLocalizations.of(context).authLoginConsentMiddle),
                TextSpan(text: AppLocalizations.of(context).authLoginPrivacyPolicy, style: link),
                TextSpan(text: AppLocalizations.of(context).authLoginConsentEnd),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          agreed
              ? AppLocalizations.of(context).authLoginHealthStaysOnPhone
              : AppLocalizations.of(context).authLoginTickToContinue,
          style: AppTextStyles.body.copyWith(color: OnboardingColors.mutedText),
        ),
        if (_error != null) ...[
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              const Icon(
                Icons.error_outline,
                size: 20,
                color: AppColors.actionPink,
              ),
              Expanded(
                child: Text(
                  _error!,
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.actionPink,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
