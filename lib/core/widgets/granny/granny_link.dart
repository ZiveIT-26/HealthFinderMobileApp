import 'package:material_ui/material_ui.dart';

import '../../theme/granny_theme.dart';

/// One tappable value of a [GrannyLinkLine]: a phone, an email, an address.
typedef GrannyLink = ({String text, String semanticLabel, VoidCallback onTap});

/// Icon + underlined values, one under the other (several phones are
/// separate links). Each link is at least [GrannySizes.target] high and
/// underlined, so it is easy to hit and seen as a link without its color.
class GrannyLinkLine extends StatelessWidget {
  const GrannyLinkLine({
    super.key,
    required this.icon,
    required this.links,
    this.small = false,
  });

  /// [Icon] or AppIcon, tinted by the line.
  final Widget icon;
  final List<GrannyLink> links;

  /// The smallest text size (16), for the source line.
  final bool small;

  @override
  Widget build(BuildContext context) {
    final style = small
        ? GrannyTextStyles.link.copyWith(fontSize: 16, height: 24 / 16)
        : GrannyTextStyles.link;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: GrannySizes.gapSmall + 4,
      children: [
        _LineIcon(icon),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final link in links)
                Semantics(
                  link: true,
                  label: link.semanticLabel,
                  excludeSemantics: true,
                  child: InkWell(
                    onTap: link.onTap,
                    borderRadius: BorderRadius.circular(GrannySizes.buttonRadius),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: GrannySizes.target),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Text(link.text, style: style),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Icon + plain text (opening hours, distance), lined up with
/// [GrannyLinkLine].
class GrannyInfoLine extends StatelessWidget {
  const GrannyInfoLine({super.key, required this.icon, required this.text});

  final Widget icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: GrannySizes.gapSmall + 4,
        children: [
          _LineIcon(icon),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(text, style: GrannyTextStyles.body),
            ),
          ),
        ],
      ),
    );
  }
}

class _LineIcon extends StatelessWidget {
  const _LineIcon(this.icon);

  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: GrannySizes.target,
      child: IconTheme(
        data: const IconThemeData(size: GrannySizes.icon, color: GrannyColors.actionOnSoft),
        child: Center(child: ExcludeSemantics(child: icon)),
      ),
    );
  }
}
