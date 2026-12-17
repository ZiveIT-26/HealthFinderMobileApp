import 'package:material_ui/material_ui.dart';

import '../../../../core/auth/auth_controller.dart';
import '../../../../core/auth/auth_user.dart';
import '../../../../core/data/repositories.dart';
import '../../../../core/widgets/app_snack_bar.dart';
import '../../../../core/widgets/confirm_delete.dart';
import '../../../../l10n/app_localizations.dart';

/// "Delete account" on the profile: after confirmation deletes the account
/// on the server (chats and the assistant's memories go with it), then the
/// user's data on this device, and signs out.
Future<void> confirmDeleteAccount(BuildContext context) async {
  final l10n = AppLocalizations.of(context);
  final confirmed = await confirmDelete(
    context,
    title: l10n.authDeleteAccountTitle,
    message: l10n.authDeleteAccountMessage,
  );
  if (!confirmed) return;

  try {
    // Sends the app to the login screen when done.
    await authController.deleteAccount();
  } on AuthException catch (e) {
    if (!context.mounted) return;
    showAppSnackBar(context, e.text(AppLocalizations.of(context)));
  }
}

/// "Delete local data" in Settings: after confirmation removes the user's
/// data from this device (`AccountService.deleteMyData`) and signs out. The
/// account and the chats on the server stay.
Future<void> confirmDeleteLocalData(BuildContext context) async {
  final account = RepositoriesScope.of(context).account;
  final l10n = AppLocalizations.of(context);
  final confirmed = await confirmDelete(
    context,
    title: l10n.authDeleteLocalDataTitle,
    message: l10n.authDeleteLocalDataMessage,
  );
  if (!confirmed) return;

  await account.deleteMyData();
  // Revokes the token, signs out of Google too and sends the app to the
  // login screen.
  await authController.signOut();
}
