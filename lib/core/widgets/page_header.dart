import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../theme/theme.dart';
import 'app_button.dart';

/// Inner page header: back button plus title.
class PageHeader extends StatelessWidget {
  const PageHeader({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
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
            tooltip: 'Back',
            onTap: () => context.pop(),
          ),
          Expanded(child: Text(title, style: AppTextStyles.pageTitle)),
        ],
      ),
    );
  }
}
