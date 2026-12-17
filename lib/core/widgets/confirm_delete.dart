import 'package:material_ui/material_ui.dart';

import '../mode/mode_variant.dart';
import '../theme/granny_theme.dart';
import '../theme/theme.dart';
import '../../l10n/app_localizations.dart';
import 'design_scale.dart';

/// Asks to confirm a deletion: [title], [message], "Cancel" and a pink
/// "Delete". True only when "Delete" was tapped. In granny mode larger text,
/// 48 px buttons and the darker pink (7:1).
Future<bool> confirmDelete(
  BuildContext context, {
  required String title,
  required String message,
}) async {
  final granny = context.isGrannyMode;
  final l10n = AppLocalizations.of(context);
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
      Builder(
        builder: (context) => TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          style: buttonStyle,
          child: Text(l10n.commonCancel),
        ),
      ),
      Builder(
        builder: (context) => TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: (buttonStyle ?? const ButtonStyle()).merge(
            TextButton.styleFrom(
              foregroundColor: granny ? AppColors.actionPinkPressed : AppColors.actionPink,
            ),
          ),
          child: Text(l10n.commonDelete),
        ),
      ),
    ],
  );
  final confirmed = await showDialog<bool>(
    context: context,
    // Real text size in granny mode, as the granny screens.
    builder: (context) => granny ? UnscaledText(child: dialog) : dialog,
  );
  return confirmed == true;
}
