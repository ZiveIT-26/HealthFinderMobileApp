import 'package:material_ui/material_ui.dart';

import '../../../../core/auth/auth_controller.dart';
import '../../../../core/auth/auth_user.dart';
import '../../../../core/data/repositories.dart';
import '../../../../core/mode/mode_variant.dart';
import '../../../../core/theme/granny_theme.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/design_scale.dart';

/// "Delete account" on the profile: after confirmation deletes the account
/// on the server (chats and the assistant's memories go with it), then the
/// user's data on this device, and signs out.
Future<void> confirmDeleteAccount(BuildContext context) async {
  final confirmed = await _confirmDelete(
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
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(e.message)),
    );
  }
}

/// "Delete local data" in Settings: after confirmation removes the user's
/// data from this device (`AccountService.deleteMyData`) and signs out. The
/// account and the chats on the server stay.
Future<void> confirmDeleteLocalData(BuildContext context) async {
  final account = RepositoriesScope.of(context).account;
  final confirmed = await _confirmDelete(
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

Future<bool> _confirmDelete(
  BuildContext context, {
  required String title,
  required String message,
}) async {
  final granny = context.isGrannyMode;
  // Granny mode: larger text and 48 px buttons, the dark pink (7:1).
  final buttonStyle = granny
      ? TextButton.styleFrom(
          minimumSize: const Size(GrannySizes.target, GrannySizes.target),
          textStyle: GrannyTextStyles.button,
        )
      : null;
  final dialog = AlertDialog(
    backgroundColor: AppColors.white,
    title: Text(title, style: granny ? GrannyTextStyles.heading : AppTextStyles.title),
    content: Text(message, style: granny ? GrannyTextStyles.body : AppTextStyles.body),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(false),
        style: buttonStyle,
        child: const Text('Cancel'),
      ),
      TextButton(
        onPressed: () => Navigator.of(context).pop(true),
        style: (buttonStyle ?? const ButtonStyle()).merge(
          TextButton.styleFrom(
            foregroundColor: granny ? AppColors.actionPinkPressed : AppColors.actionPink,
          ),
        ),
        child: const Text('Delete'),
      ),
    ],
  );
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => granny ? UnscaledText(child: dialog) : dialog,
  );
  return confirmed == true;
}
