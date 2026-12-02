import 'package:flutter/widgets.dart';

/// Honors the system "Remove animations" / "Reduce motion" setting
/// (WCAG 2.3.3): non-essential animations take [Duration.zero] then.
///
/// ```dart
/// AnimatedSwitcher(duration: context.motion(const Duration(milliseconds: 300)), ...)
/// ```
extension ReducedMotion on BuildContext {
  /// Whether the user asked the system to turn animations off.
  bool get reduceMotion => MediaQuery.disableAnimationsOf(this);

  /// [duration], or zero when animations are turned off.
  Duration motion(Duration duration) => reduceMotion ? Duration.zero : duration;
}
