import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Scales the whole app uniformly, text included, so narrow phones look
/// closer to the Figma proportions. Wider screens stay 1:1.
///
/// The app is laid out at a virtual width of [designWidth] and scaled down
/// to the real width. Insets (status bar, keyboard) are converted to that
/// virtual size too, so they still line up after scaling.
class DesignScale extends StatelessWidget {
  const DesignScale({super.key, required this.child});

  /// Virtual width the app is laid out at. The Figma screens are 430 wide;
  /// 400 scales a little less, so text stays readable on narrow phones
  /// (0.9 on a 360 wide phone instead of 0.84).
  static const designWidth = 400.0;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final scale = math.min(1.0, media.size.width / designWidth);
    if (scale >= 1 || scale <= 0) return child;

    final virtualSize = media.size / scale;
    return FittedBox(
      fit: BoxFit.fill,
      alignment: Alignment.topLeft,
      child: SizedBox.fromSize(
        size: virtualSize,
        child: MediaQuery(
          data: media.copyWith(
            size: virtualSize,
            padding: media.padding / scale,
            viewPadding: media.viewPadding / scale,
            viewInsets: media.viewInsets / scale,
            systemGestureInsets: media.systemGestureInsets / scale,
          ),
          child: child,
        ),
      ),
    );
  }
}
