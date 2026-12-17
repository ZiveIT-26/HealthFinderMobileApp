import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../mode/mode_variant.dart';
import '../theme/theme.dart';
import '../../l10n/app_localizations.dart';
import 'app_button.dart';
import 'design_scale.dart';
import 'granny/granny_layout.dart';

/// Inner page header: back button plus title. In granny mode the larger
/// [GrannyPageHeader].
class PageHeader extends StatelessWidget {
  const PageHeader({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    // Real text size, as the granny screens.
    if (context.isGrannyMode) return UnscaledText(child: GrannyPageHeader(title: title));
    return Padding(
      // Same size and padding as the chat header.
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screen,
        vertical: AppSpacing.s,
      ),
      child: Row(
        spacing: AppSpacing.m,
        children: [
          // Soft purple, like the voice buttons on Home.
          AppButton.icon(
            const Icon(Icons.chevron_left),
            variant: AppButtonVariant.soft,
            size: AppButtonSize.compact,
            tooltip: AppLocalizations.of(context).commonBack,
            onTap: () => context.pop(),
          ),
          Expanded(child: Text(title, style: AppTextStyles.pageTitle)),
        ],
      ),
    );
  }
}
