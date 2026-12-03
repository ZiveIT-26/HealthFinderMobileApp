import 'package:material_ui/material_ui.dart';

import '../mode/mode_variant.dart';
import '../theme/granny_theme.dart';

/// Shows a short message at the bottom of the screen, replacing the one that
/// is shown. With [actionLabel] it has a button ("Settings", "Turn on").
///
/// In granny mode the text is 18 px, the message stays for 10 s instead of
/// 4 s (time to read it, WCAG 2.2.1) and has a close button.
void showAppSnackBar(
  BuildContext context,
  String message, {
  String? actionLabel,
  VoidCallback? onAction,
}) {
  final granny = context.isGrannyMode;
  final action = actionLabel == null || onAction == null
      ? null
      : SnackBarAction(
          label: actionLabel,
          onPressed: onAction,
          textColor: granny ? GrannyColors.soft : null,
        );

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: granny ? GrannyTextStyles.body.copyWith(color: GrannyColors.surface) : null,
        ),
        action: action,
        duration: granny ? const Duration(seconds: 10) : const Duration(seconds: 4),
        showCloseIcon: granny,
      ),
    );
}
