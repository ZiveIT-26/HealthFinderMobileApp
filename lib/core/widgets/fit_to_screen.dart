import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Scales [child] to fit a fixed design size within bounded constraints.
class FitToScreen extends StatelessWidget {
  const FitToScreen({
    super.key,
    required this.designSize,
    required this.child,
  });

  final Size designSize;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (!constraints.hasBoundedWidth ||
            !constraints.hasBoundedHeight ||
            !constraints.maxWidth.isFinite ||
            !constraints.maxHeight.isFinite ||
            constraints.maxWidth <= 0 ||
            constraints.maxHeight <= 0 ||
            !designSize.width.isFinite ||
            !designSize.height.isFinite ||
            designSize.width <= 0 ||
            designSize.height <= 0) {
          return const SizedBox.shrink();
        }

        final scale = math.min(
          constraints.maxWidth / designSize.width,
          constraints.maxHeight / designSize.height,
        );
        if (!scale.isFinite || scale <= 0) {
          return const SizedBox.shrink();
        }

        return FittedBox(
          fit: BoxFit.contain,
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: constraints.maxWidth / scale,
            height: constraints.maxHeight / scale,
            child: child,
          ),
        );
      },
    );
  }
}
