import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

/// Rounded card with a soft shadow: the base of every card on the profile
/// pages (profile, medical card, personal information, settings).
///
/// Filled with [color], or with [gradient] when given. With [onTap] the whole
/// card is tappable; ripples of tappable children are clipped to its shape.
class SurfaceCard extends StatelessWidget {
  const SurfaceCard({
    super.key,
    required this.child,
    this.padding = EdgeInsets.zero,
    this.color = AppColors.white,
    this.gradient,
    this.onTap,
    this.shadow = true,
    this.tapHint,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;
  final Gradient? gradient;
  final VoidCallback? onTap;

  /// The soft shadow of the profile pages; off for cards inside the chat.
  final bool shadow;

  /// What a tap on the card does, read by screen readers
  /// ("Opens the clinic details").
  final String? tapHint;

  static const _radius = BorderRadius.all(Radius.circular(AppRadius.card));
  static const _shadow = [
    BoxShadow(color: Color(0x0F6D5085), offset: Offset(0, 7), blurRadius: 20),
  ];

  @override
  Widget build(BuildContext context) {
    final content = Padding(padding: padding, child: child);

    final card = DecoratedBox(
      decoration: BoxDecoration(borderRadius: _radius, boxShadow: shadow ? _shadow : null),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: _radius,
        clipBehavior: Clip.antiAlias,
        child: Ink(
          width: double.infinity,
          decoration: BoxDecoration(
            color: gradient == null ? color : null,
            gradient: gradient,
            borderRadius: _radius,
          ),
          child: onTap == null ? content : InkWell(onTap: onTap, child: content),
        ),
      ),
    );
    final hint = tapHint;
    if (onTap == null || hint == null) return card;
    // The card is a button; links inside keep their own actions.
    return Semantics(button: true, hint: hint, child: card);
  }
}
