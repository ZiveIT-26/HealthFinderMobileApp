import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Line icons from the Figma "Home 06" set: 20 x 20, 1.54 stroke.
///
/// Every SVG is drawn in one color and tinted at runtime, so one file serves
/// all colors.
enum AppIcons {
  home,
  chat,
  profile,
  chevronRight('chevron_right'),
  send,
  mic,
  history,
  plus,
  close,
  search,
  doctor,
  pin,
  clock,
  phone,
  shield,
  sparkle;

  const AppIcons([this._file]);

  final String? _file;

  String get asset => 'assets/icons/${_file ?? name}.svg';
}

/// SVG counterpart of [Icon]: same sizing and [IconTheme] inheritance, so it
/// can replace an [Icon] anywhere, including inside [AppButton].
class AppIcon extends StatelessWidget {
  const AppIcon(this.icon, {super.key, this.size, this.color, this.semanticLabel});

  final AppIcons icon;

  /// Defaults to the ambient [IconTheme] size.
  final double? size;

  /// Defaults to the ambient [IconTheme] color.
  final Color? color;

  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final size = this.size ?? theme.size ?? 20;
    final color = this.color ?? theme.color ?? const Color(0xFF000000);

    // Like Icon: the outer box may be stretched by tight constraints, the
    // picture itself always keeps its size and stays centered.
    final picture = SizedBox.square(
      dimension: size,
      child: Center(
        child: SvgPicture.asset(
          icon.asset,
          width: size,
          height: size,
          colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        ),
      ),
    );

    return Semantics(
      label: semanticLabel,
      child: ExcludeSemantics(child: picture),
    );
  }
}
