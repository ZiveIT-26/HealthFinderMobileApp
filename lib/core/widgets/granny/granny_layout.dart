import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../theme/granny_theme.dart';
import 'granny_button.dart';

/// Plain rounded card of the granny screens: one radius on every corner, a
/// solid fill, no gradient or shadow.
class GrannyCard extends StatelessWidget {
  const GrannyCard({
    super.key,
    required this.child,
    this.color = GrannyColors.surface,
    this.outlined = false,
    this.padding = const EdgeInsets.all(GrannySizes.gap),
  });

  final Widget child;
  final Color color;

  /// Outline on a white card that sits on a white page.
  final bool outlined;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(GrannySizes.cardRadius),
        border: outlined
            ? Border.all(color: GrannyColors.outline, width: GrannySizes.outlineWidth)
            : null,
      ),
      child: child,
    );
  }
}

/// Heading of a page or a section, announced as a heading by screen
/// readers, so they can jump between sections.
class GrannyHeading extends StatelessWidget {
  const GrannyHeading(this.text, {super.key, this.large = false});

  final String text;

  /// Page title size instead of section size.
  final bool large;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      child: Text(text, style: large ? GrannyTextStyles.title : GrannyTextStyles.heading),
    );
  }
}

/// Header of an inner page, as the standard one: a back button and the
/// title in one row. The title wraps instead of being cut at large text.
class GrannyPageHeader extends StatelessWidget {
  const GrannyPageHeader({super.key, required this.title, this.onBack, this.action});

  final String title;

  /// Defaults to `context.pop()`.
  final VoidCallback? onBack;

  /// At the end of the row, e.g. a close button instead of "Back".
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: GrannySizes.screen,
        vertical: GrannySizes.gapSmall,
      ),
      child: Row(
        spacing: GrannySizes.gapSmall + 4,
        children: [
          if (action == null)
            GrannyIconButton(
              icon: const Icon(Icons.chevron_left),
              tooltip: AppLocalizations.of(context).commonBack,
              onTap: onBack ?? () => context.pop(),
            ),
          Expanded(child: GrannyHeading(title, large: true)),
          ?action,
        ],
      ),
    );
  }
}

/// Label and value on separate lines: "Address" / "Národná trieda 214/27".
/// Read as one item by screen readers.
class GrannyLabeledValue extends StatelessWidget {
  const GrannyLabeledValue({
    super.key,
    required this.label,
    required this.value,
    this.icon,
  });

  final String label;
  final String value;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: GrannySizes.gapSmall + 4,
        children: [
          if (icon case final icon?)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Icon(icon, size: GrannySizes.icon, color: GrannyColors.actionOnSoft),
            ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: GrannyTextStyles.label),
                Text(value, style: GrannyTextStyles.body),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
