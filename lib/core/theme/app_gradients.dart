import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Widget backgrounds from Figma. Each background is a linear gradient
/// with several soft elliptical radial glows on top.
/// Rendered by GradientSurface in core/widgets.
abstract final class AppGradients {
  static const ai = CardBackground(
    base: LinearGradient(
      begin: Alignment(-0.72, -1.73),
      end: Alignment(0.72, 1.73),
      colors: [Color(0xFFC881FF), Color(0xFFF6ABFF), Color(0xFFFFEADD)],
      stops: [0, 0.55, 1],
    ),
    glows: [
      // Figma diamond overlay at 20% opacity (white centre fading to violet),
      // approximated with an elliptical glow.
      Glow(
        center: Alignment(-0.57, -0.28),
        radiusX: 0.39,
        radiusY: 0.98,
        colors: [Color(0x33FFFFFF), Color(0x33D3CCFF), Color(0x33A898FF), Color(0x337C65FF), Color(0x33664BFF), Color(0x335031FF)],
        stops: [0, 0.25, 0.5, 0.75, 0.875, 1],
      ),
      Glow(center: Alignment(-0.50, 0.74), radiusX: 0.80, radiusY: 0.50, color: Color(0xFFFF97BC), opacity: 0.8),
      Glow(center: Alignment(-0.10, 0.10), radiusX: 0.65, radiusY: 0.55, color: Color(0xFFFFF1D6), opacity: 0.5),
    ],
  );

  static const medications = CardBackground(
    base: LinearGradient(
      begin: Alignment(-0.83, -1.44),
      end: Alignment(0.83, 1.44),
      colors: [Color(0xFF53C7ED), Color(0xFF9DE18D), Color(0xFFFFFD4B)],
      stops: [0, 0.48, 1],
    ),
    glows: [
      Glow(center: Alignment(-0.60, -0.84), radiusX: 0.70, radiusY: 0.75, color: Color(0xFF43B960), opacity: 0.55),
      Glow(center: Alignment(0.76, 0.76), radiusX: 0.80, radiusY: 0.60, color: Color(0xFFFFFD4B), opacity: 0.66),
      Glow(center: Alignment(-0.20, -0.06), radiusX: 0.70, radiusY: 0.60, color: Color(0xFFFFFBBC), opacity: 0.42),
    ],
  );

  static const mood = CardBackground(
    base: LinearGradient(
      begin: Alignment(-0.84, -1.41),
      end: Alignment(0.84, 1.41),
      colors: [Color(0xFFFEB9C8), Color(0xFFFDC2CE), Color(0xFFF9E2D4)],
      stops: [0, 0.60, 1],
    ),
    glows: [
      // In Figma the two lower glows are slightly rotated; here they are not, which looks nearly identical.
      Glow(center: Alignment(1.00, -1.00), radiusX: 1.10, radiusY: 1.02, color: Color(0xFFFF5B6A), opacity: 0.79),
      Glow(center: Alignment(-0.83, 0.60), radiusX: 0.87, radiusY: 0.92, color: Color(0xFFFFC65B), opacity: 0.70),
      Glow(center: Alignment(0.98, 0.90), radiusX: 0.80, radiusY: 0.75, color: Color(0xFFF6867A), opacity: 0.44),
      Glow(center: Alignment(-0.26, -0.70), radiusX: 0.75, radiusY: 0.65, color: Color(0xFFFFEBD3), opacity: 0.48),
    ],
  );

  static const weather = CardBackground(
    base: LinearGradient(
      begin: Alignment(-0.94, -1.17),
      end: Alignment(0.94, 1.17),
      colors: [Color(0xFFC3F0F7), Color(0xFFABE0FF), Color(0xFF67C2FF)],
      stops: [0, 0.55, 1],
    ),
    glows: [
      Glow(center: Alignment(-0.14, 0.72), radiusX: 0.80, radiusY: 0.75, color: Color(0xFF3DFFE5), opacity: 0.61),
      Glow(center: Alignment(0.06, -0.16), radiusX: 0.725, radiusY: 0.70, color: Color(0xFF43B960), opacity: 0.25),
      Glow(center: Alignment(-0.92, -0.88), radiusX: 0.85, radiusY: 0.70, color: Color(0xFFEFFBD3), opacity: 0.43),
    ],
  );

  /// AI chat: welcome hero card under the mascot.
  static const chatWelcome = CardBackground(
    base: LinearGradient(
      begin: Alignment(-0.79, -0.62), // 128deg, as in Figma
      end: Alignment(0.79, 0.62),
      colors: [Color(0xFFC881FF), Color(0xFFF6ABFF), Color(0xFFFFEADD)],
      stops: [0, 0.55, 1],
    ),
    glows: [
      // Figma diamond overlay at 20% opacity (white centre fading to violet),
      // approximated with an elliptical glow.
      Glow(
        center: Alignment(-0.57, -0.28),
        radiusX: 0.43,
        radiusY: 0.87,
        colors: [Color(0x33FFFFFF), Color(0x33D3CCFF), Color(0x33A898FF), Color(0x337C65FF), Color(0x33664BFF), Color(0x335031FF)],
        stops: [0, 0.25, 0.5, 0.75, 0.875, 1],
      ),
      Glow(center: Alignment(-0.50, 0.74), radiusX: 0.80, radiusY: 0.50, color: Color(0xFFFF97BC), opacity: 0.8),
      Glow(center: Alignment(-0.10, 0.10), radiusX: 0.65, radiusY: 0.55, color: Color(0xFFFFF1D6), opacity: 0.5),
    ],
  );

  /// Medication row that is still due: white fading to lilac on the right.
  static const medicationDue = LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFFFFFFF), Color(0xFFD8B8FF)],
    stops: [0, 0.8, 1],
  );

  /// AI chat: doctor result card (pink to lavender, 120deg as in Figma).
  static const doctorCard = LinearGradient(
    begin: Alignment(-1.05, -0.88),
    end: Alignment(1.05, 0.88),
    colors: [AppColors.chipGradientStart, AppColors.chipGradientEnd],
  );

  /// AI chat: history drawer background (99deg as in Figma).
  static const historyDrawer = LinearGradient(
    begin: Alignment(-1.36, -0.08),
    end: Alignment(1.36, 0.08),
    colors: [AppColors.chipGradientStart, AppColors.chipGradientEnd],
  );

  /// AI chat: user message bubble.
  static const chatUserBubble = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF4EDF8), Color(0xFFEDE3F5)],
  );

  /// AI chat: robot avatar background in the header.
  static const chatAvatar = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF2E8EF), Color(0xFFE9D8EB)],
  );

  /// Detail pages: hero card at the top (e.g. clinic name).
  static const detailHero = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF6F0FA), Color(0xFFEEE6F8)],
  );

  // Weather metric tile backgrounds: color at the top fading to white.
  static const metricLow = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFB1E7FF), Color(0xFFFFFFFF)],
  ); // UV Low, Heatwave Low
  static const metricGood = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFC6FFB1), Color(0xFFFFFFFF)],
  ); // Air Quality Good
  static const metricModerate = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFECB1), Color(0xFFFFFFFF)],
  ); // Pollen Moderate
  static const metricHigh = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFD1B1), Color(0xFFFFFFFF)],
  ); 
  static const metricVeryHigh = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFB1CA), Color(0xFFFFFFFF)],
  );
  static const metricExtreme = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFCDA4FF), Color(0xFFFFE1E1)],
  );
  static const metricNotAvailable = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFDBE5F2), Color(0xFFFFE1E1)],
  );
  // Metrics without a status (pressure, humidity) use AppColors.surface.
}

/// Card background: base gradient plus glows, bottom to top.
class CardBackground {
  const CardBackground({required this.base, this.glows = const []});

  final LinearGradient base;
  final List<Glow> glows;
}

/// Elliptical color glow that fades out towards its edges.
/// [center] is in Alignment coordinates (-1..1),
/// [radiusX] / [radiusY] are fractions of the card width / height.
class Glow {
  const Glow({
    required this.center,
    required this.radiusX,
    required this.radiusY,
    Color? color,
    double opacity = 1,
    List<Color>? colors,
    List<double>? stops,
  })  : _color = color,
        _opacity = opacity,
        _colors = colors,
        _stops = stops;

  final Alignment center;
  final double radiusX;
  final double radiusY;
  final Color? _color;
  final double _opacity;
  final List<Color>? _colors;
  final List<double>? _stops;

  RadialGradient toGradient() {
    final colors = _colors ?? _fade(_color!, _opacity);
    return RadialGradient(
      center: center,
      radius: 0.5,
      colors: colors,
      stops: _stops ?? const [0, 0.5, 1],
      transform: _EllipseTransform(center, radiusX, radiusY),
    );
  }
}

List<Color> _fade(Color color, double opacity) => [
      color.withValues(alpha: opacity),
      color.withValues(alpha: opacity * 0.6),
      color.withValues(alpha: 0),
    ];

/// Stretches the RadialGradient circle into an ellipse of the required size.
class _EllipseTransform extends GradientTransform {
  const _EllipseTransform(this.center, this.radiusX, this.radiusY);

  final Alignment center;
  final double radiusX;
  final double radiusY;

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    final baseRadius = bounds.shortestSide * 0.5;
    final sx = radiusX * bounds.width / baseRadius;
    final sy = radiusY * bounds.height / baseRadius;
    final p = center.withinRect(bounds);
    return Matrix4.translationValues(p.dx, p.dy, 0)
      ..multiply(Matrix4.diagonal3Values(sx, sy, 1))
      ..multiply(Matrix4.translationValues(-p.dx, -p.dy, 0));
  }
}
