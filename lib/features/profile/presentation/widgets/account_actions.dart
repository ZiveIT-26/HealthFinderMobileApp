import 'package:material_ui/material_ui.dart';

import '../../../../core/auth/auth_controller.dart';
import '../../../../core/auth/auth_user.dart';
import '../../../../core/data/repositories.dart';
import '../../../../core/widgets/app_snack_bar.dart';
import '../../../../core/widgets/confirm_delete.dart';

/// "Delete account" on the profile: after confirmation deletes the account
/// on the server (chats and the assistant's memories go with it), then the
/// user's data on this device, and signs out.
Future<void> confirmDeleteAccount(BuildContext context) async {
  final confirmed = await confirmDelete(
    context,
    title: 'Delete your account?',
    message: 'Your account, chats and everything the assistant remembers '
        'about you will be deleted from the server. Your personal '
        'information, medical card and settings will be removed from this '
        "device. This can't be undone.",
  );
  if (!confirmed) return;

  try {
    // Sends the app to the login screen when done.
    await authController.deleteAccount();
  } on AuthException catch (e) {
    if (!context.mounted) return;
    showAppSnackBar(context, e.message);
  }
}

/// "Delete local data" in Settings: after confirmation removes the user's
/// data from this device (`AccountService.deleteMyData`) and signs out. The
/// account and the chats on the server stay.
Future<void> confirmDeleteLocalData(BuildContext context) async {
  final account = RepositoriesScope.of(context).account;
  final confirmed = await confirmDelete(
    context,
    title: 'Delete your data on this device?',
    message: 'Your personal information, medical card, settings and '
        'consents will be removed from this device for good, and you will '
        'be signed out. Your account and chats on the server are not '
        'affected.',
  );
  if (!confirmed) return;

  await account.deleteMyData();
  // Revokes the token, signs out of Google too and sends the app to the
  // login screen.
  await authController.signOut();
}
