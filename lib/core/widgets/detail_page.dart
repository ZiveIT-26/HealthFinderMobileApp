import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';
import 'design_scale.dart';
import 'page_header.dart';

/// Inner page opened above the bottom navigation: back button with [title]
/// and the page [body], usually a `SectionList`. [action] sits at the right
/// end of the header, e.g. a "Save" button.
class DetailPage extends StatelessWidget {
  const DetailPage({
    super.key,
    required this.title,
    required this.body,
    this.action,
    this.realTextSize = false,
  });

  final String title;
  final Widget body;
  final Widget? action;

  /// Text of the [body] keeps its real size ([UnscaledText]): pages that are
  /// read and filled in, such as settings and the medical card.
  final bool realTextSize;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: PageHeader(title: title)),
                if (action case final action?)
                  Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.screen),
                    child: action,
                  ),
              ],
            ),
            Expanded(child: realTextSize ? UnscaledText(child: body) : body),
          ],
        ),
      ),
    );
  }
}
