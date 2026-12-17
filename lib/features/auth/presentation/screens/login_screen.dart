import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/auth/auth_controller.dart';
import '../../../../core/auth/auth_user.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_snack_bar.dart';
import '../../../../l10n/app_localizations.dart';

/// Shown when there is no saved session. The router leaves this screen
/// by itself once [authController] reports a signed-in user.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _busy = false;

  Future<void> _run(Future<void> Function() signIn) async {
    setState(() => _busy = true);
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
    showAppSnackBar(context, message(AppLocalizations.of(context)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        minimum: const EdgeInsets.fromLTRB(24, 25, 24, 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Spacer(),
            Text('HealthFinder', textAlign: TextAlign.center, style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.s),
            Text(
              l10n.authLoginSubtitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.body,
            ),
            const Spacer(),
            AppButton.text(
              _busy ? l10n.authLoginSigningIn : l10n.authLoginContinueGoogle,
              size: AppButtonSize.large,
              expanded: true,
              onTap: _busy ? null : () => _run(authController.signInWithGoogle),
            ),
            if (kDebugMode) ...[
              const SizedBox(height: AppSpacing.m),
              AppButton.text(
                'Test login (debug only)',
                variant: AppButtonVariant.soft,
                size: AppButtonSize.large,
                expanded: true,
                onTap: _busy ? null : () => _run(authController.signInForTesting),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
