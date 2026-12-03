import 'package:material_ui/material_ui.dart';

import '../mode/mode_variant.dart';
import '../theme/granny_theme.dart';
import '../theme/theme.dart';

/// One tappable value of a [LinkLine]: a phone, an email, an address.
typedef LinkTarget = ({String text, String semanticLabel, VoidCallback onTap});

/// Sizes of [LinkLine] and [InfoLine] in the current mode: granny mode has
/// 48 px targets and larger text.
class _LineSizes {
  _LineSizes(BuildContext context) : granny = context.isGrannyMode;

  final bool granny;

  double get minHeight => granny ? GrannySizes.target : 36;
  double get iconSize => granny ? GrannySizes.icon : 20;
  double get gap => granny ? GrannySizes.gapSmall + 4 : AppSpacing.s;

  /// Centers one line of text in [minHeight].
  double get padding => granny ? 10 : AppSpacing.s;

  TextStyle link({required bool small}) {
    if (!granny) {
      return small ? AppTextStyles.link.copyWith(fontSize: 12, height: 16 / 12) : AppTextStyles.link;
    }
    return small ? GrannyTextStyles.link.copyWith(fontSize: 16, height: 24 / 16) : GrannyTextStyles.link;
  }

  TextStyle get text => granny ? GrannyTextStyles.body : AppTextStyles.chatInfo;
}

/// Icon + underlined values (map, dialer, mail, source), one under the
/// other: several phones are separate links. Underlined, so it reads as a
/// link without its color; each link is at least 36 high (48 in granny
/// mode), so it is easy to hit and does not trigger a tappable card around.
class LinkLine extends StatelessWidget {
  const LinkLine({super.key, required this.icon, required this.links, this.small = false});

  /// [Icon] or AppIcon, tinted by the line.
  final Widget icon;
  final List<LinkTarget> links;

  /// The smallest text size, for a source line.
  final bool small;

  @override
  Widget build(BuildContext context) {
    final sizes = _LineSizes(context);
    final style = sizes.link(small: small);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: sizes.gap,
      children: [
        _LineIcon(icon, sizes),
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
                    borderRadius: BorderRadius.circular(AppRadius.control),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: sizes.minHeight),
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: sizes.padding),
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

/// Icon + plain text (opening hours, distance), lined up with [LinkLine].
class InfoLine extends StatelessWidget {
  const InfoLine({super.key, required this.icon, required this.text});

  final Widget icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final sizes = _LineSizes(context);
    return MergeSemantics(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: sizes.gap,
        children: [
          _LineIcon(icon, sizes),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: sizes.padding),
              child: Text(text, style: sizes.text),
            ),
          ),
        ],
      ),
    );
  }
}

class _LineIcon extends StatelessWidget {
  const _LineIcon(this.icon, this.sizes);

  final Widget icon;
  final _LineSizes sizes;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: sizes.minHeight,
      child: IconTheme(
        // Dark brand: 7:1 on white and on the card gradients.
        data: IconThemeData(size: sizes.iconSize, color: AppColors.actionPurplePressed),
        child: Center(child: ExcludeSemantics(child: icon)),
      ),
    );
  }
}
