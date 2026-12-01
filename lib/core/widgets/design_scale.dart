import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Scales the whole app uniformly, text included, so narrow phones look
/// closer to the Figma proportions. Wider screens stay 1:1.
///
/// The app is laid out at a virtual width of [designWidth] and scaled down
/// to the real width. Insets (status bar, keyboard) are converted to that
/// virtual size too, so they still line up after scaling.
///
/// Text that people read or type at length (chat messages, input fields)
/// can keep its real size with [UnscaledText].
class DesignScale extends StatelessWidget {
  const DesignScale({super.key, required this.child});

  /// Virtual width the app is laid out at. The Figma screens are 430 wide;
  /// 400 scales a little less, so text stays readable on narrow phones
  /// (0.9 on a 360 wide phone instead of 0.84).
  static const designWidth = 400.0;

  final Widget child;

  /// The current layout scale: 1 when nothing is scaled.
  static double of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_DesignScaleScope>()?.scale ?? 1;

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
          child: _DesignScaleScope(scale: scale, child: child),
        ),
      ),
    );
  }
}

class _DesignScaleScope extends InheritedWidget {
  const _DesignScaleScope({required this.scale, required super.child});

  final double scale;

  @override
  bool updateShouldNotify(_DesignScaleScope oldWidget) => scale != oldWidget.scale;
}

/// Undoes [DesignScale] for the text in [child]: fonts keep their real size
/// (plus the system font size), while the layout around stays scaled.
class UnscaledText extends StatelessWidget {
  const UnscaledText({super.key, required this.child});

  static const _bodyFontSize = 14.0;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scale = DesignScale.of(context);
    if (scale >= 1) return child;
    final media = MediaQuery.of(context);
    // The system scaler as a linear factor (read at body size), divided by
    // the layout scale so the scaled-down canvas brings text back to size.
    final system = media.textScaler.scale(_bodyFontSize) / _bodyFontSize;
    return MediaQuery(
      data: media.copyWith(textScaler: TextScaler.linear(system / scale)),
      // Text below is real size already: a nested UnscaledText does nothing.
      child: _DesignScaleScope(scale: 1, child: child),
    );
  }
}
