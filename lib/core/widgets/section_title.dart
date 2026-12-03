import 'package:material_ui/material_ui.dart';

import '../mode/mode_variant.dart';
import '../theme/granny_theme.dart';
import '../theme/theme.dart';
import 'grouped_card.dart';

/// Section title on the profile pages: "My health", "Notifications".
/// Same style as the titles on Home and in the chat ("Try asking").
/// [trailing] sits at the right end, e.g. an "add" button of a list.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      // Extra space above: 16 (list gap) + 8 between sections.
      padding: const EdgeInsets.fromLTRB(2, AppSpacing.s, 2, 0),
      child: Row(
        spacing: AppSpacing.m,
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                title,
                style: context.isGrannyMode ? GrannyTextStyles.heading : AppTextStyles.title,
              ),
            ),
          ),
          // Lined up with the controls inside the cards below (switches).
          if (trailing case final trailing?)
            Padding(
              padding: EdgeInsets.only(right: GroupedCard.tilePadding.right - 2),
              child: trailing,
            ),
        ],
      ),
    );
  }
}
