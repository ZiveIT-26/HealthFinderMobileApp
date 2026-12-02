import 'package:material_ui/material_ui.dart';

import '../../theme/granny_theme.dart';

/// Tappable surface of the granny screens: ink splash, a visible focus ring
/// for keyboards and switch access (WCAG 2.4.7 / 2.4.13), and at least
/// [GrannySizes.target] high. Buttons, chips and rows are built on it.
class GrannyTappable extends StatefulWidget {
  const GrannyTappable({
    super.key,
    required this.child,
    required this.onTap,
    this.color = Colors.transparent,
    this.gradient,
    this.borderRadius = GrannySizes.buttonRadius,
    this.outline,
    this.minHeight = GrannySizes.target,
    this.minWidth = GrannySizes.target,
    this.padding = EdgeInsets.zero,
  });

  final Widget child;

  /// Null disables it.
  final VoidCallback? onTap;

  final Color color;

  /// Painted instead of [color], e.g. the suggestion chip gradient.
  final Gradient? gradient;
  final double borderRadius;

  /// Outline color, e.g. [GrannyColors.outline] on a white surface.
  final Color? outline;

  final double minHeight;
  final double minWidth;
  final EdgeInsetsGeometry padding;

  @override
  State<GrannyTappable> createState() => _GrannyTappableState();
}

class _GrannyTappableState extends State<GrannyTappable> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(widget.borderRadius);
    final outline = widget.outline;
    final gradient = widget.gradient;

    return Container(
      decoration: gradient == null
          ? null
          : BoxDecoration(gradient: gradient, borderRadius: radius),
      // Painted on top, so the ring never shifts the layout.
      foregroundDecoration: BoxDecoration(
        borderRadius: radius,
        border: _focused
            ? Border.all(color: GrannyColors.focus, width: GrannySizes.focusWidth)
            : outline == null
                ? null
                : Border.all(color: outline, width: GrannySizes.outlineWidth),
      ),
      child: Material(
        color: gradient == null ? widget.color : Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: widget.onTap,
          onFocusChange: (value) => setState(() => _focused = value),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: widget.minHeight,
              minWidth: widget.minWidth,
            ),
            child: Padding(padding: widget.padding, child: widget.child),
          ),
        ),
      ),
    );
  }
}
