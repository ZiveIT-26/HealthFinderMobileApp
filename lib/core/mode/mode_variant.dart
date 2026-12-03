import 'package:flutter/widgets.dart';

import '../storage/settings_scope.dart';

/// Granny mode: a second, simpler variant of the screens with larger text
/// and controls (Figma page "11 · Screen Granymode"). Switched in Settings,
/// stored on the device (`AppPreferences.grannyMode`).
///
/// How to add a granny variant of a screen: docs/granny-mode.md.
extension GrannyModeContext on BuildContext {
  /// Whether Granny mode is on. Rebuilds the caller when it changes.
  bool get isGrannyMode => SettingsScope.of(this).grannyMode;
}

/// Builds [granny] in Granny mode and [standard] otherwise. Screens without
/// a granny variant yet pass only [standard] and stay the same in both
/// modes.
///
/// Used in the router for every screen, so a new variant is plugged in
/// there with one argument:
///
/// ```dart
/// builder: (context, state) => ModeVariant(
///   standard: (_) => const HomeScreen(),
///   granny: (_) => const HomeGrannyScreen(),
/// ),
/// ```
class ModeVariant extends StatelessWidget {
  const ModeVariant({super.key, required this.standard, this.granny});

  final WidgetBuilder standard;
  final WidgetBuilder? granny;

  @override
  Widget build(BuildContext context) {
    final granny = this.granny;
    if (granny != null && context.isGrannyMode) return granny(context);
    return standard(context);
  }
}
