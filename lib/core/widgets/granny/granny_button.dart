import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/granny_theme.dart';
import 'granny_tappable.dart';

/// Look of a [GrannyButton].
enum GrannyButtonVariant {
  /// Brand purple with white text: the main action of a block.
  filled,

  /// Soft purple with dark purple text: other actions.
  soft,

  /// White with an outline: choices in a list (suggestions, options).
  outlined,

  /// No background, dark text: a quiet action on a white page. On a colored
  /// card use [outlined], so it still looks like a button.
  text,

  /// Soft pink with dark pink text (7:1): a destructive action
  /// ("Delete account"), or a second action of a pink block (mood).
  danger,

  /// Pink with white text (7.6:1): the main action of a pink block (mood).
  accent,
}

/// Background, foreground and outline of a [variant].
(Color, Color, Color?) _colors(GrannyButtonVariant variant) => switch (variant) {
      GrannyButtonVariant.filled => (GrannyColors.action, GrannyColors.surface, null),
      GrannyButtonVariant.soft => (GrannyColors.soft, GrannyColors.actionOnSoft, null),
      GrannyButtonVariant.outlined => (GrannyColors.surface, GrannyColors.ink, GrannyColors.outline),
      GrannyButtonVariant.text => (Colors.transparent, GrannyColors.text, null),
      GrannyButtonVariant.danger => (AppColors.pinkSoft, AppColors.actionPinkPressed, null),
      GrannyButtonVariant.accent => (AppColors.actionPink, AppColors.textOnAction, null),
    };

/// Button of the granny screens (Figma "Send question"): 55 high, 20 px
/// bold text that wraps instead of being cut off at large text sizes.
class GrannyButton extends StatelessWidget {
  const GrannyButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.variant = GrannyButtonVariant.filled,
    this.expanded = true,
    this.alignStart = false,
    this.semanticLabel,
    this.compact = false,
  });

  final String label;

  /// Null disables the button.
  final VoidCallback? onTap;

  /// [Icon] or AppIcon; takes the color and size of the button.
  final Widget? icon;

  final GrannyButtonVariant variant;

  /// Full width of the parent.
  final bool expanded;

  /// Text at the start instead of centered: long labels in lists.
  final bool alignStart;

  /// Read by screen readers instead of [label], when the label alone is
  /// not enough ("Call 112" instead of "112").
  final String? semanticLabel;

  /// 48 high instead of 55: next to the 48 icon buttons of a header.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final (background, foreground, outline) = _colors(variant);
    final enabled = onTap != null;

    final content = IconTheme(
      data: IconThemeData(color: foreground, size: GrannySizes.icon),
      child: Row(
        mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: alignStart ? MainAxisAlignment.start : MainAxisAlignment.center,
        spacing: GrannySizes.gapSmall + 4,
        children: [
          ?icon,
          Flexible(
            child: Text(
              label,
              textAlign: alignStart ? TextAlign.start : TextAlign.center,
              style: GrannyTextStyles.button.copyWith(color: foreground),
            ),
          ),
        ],
      ),
    );

    return Semantics(
      button: true,
      enabled: enabled,
      label: semanticLabel,
      excludeSemantics: semanticLabel != null,
      child: Opacity(
        // Disabled is also announced by the reader; the dim look is a hint.
        opacity: enabled ? 1 : 0.5,
        child: GrannyTappable(
          onTap: onTap,
          color: background,
          outline: outline,
          minHeight: compact ? GrannySizes.target : GrannySizes.control,
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: compact ? 10 : 14),
          child: content,
        ),
      ),
    );
  }
}

/// Square icon button, 48 x 48 (Figma "Open widget"). [tooltip] is
/// required: it is the name read by TalkBack / VoiceOver.
class GrannyIconButton extends StatelessWidget {
  const GrannyIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.variant = GrannyButtonVariant.soft,
    this.size = GrannySizes.target,
  });

  final Widget icon;
  final String tooltip;
  final VoidCallback? onTap;
  final GrannyButtonVariant variant;
  final double size;

  @override
  Widget build(BuildContext context) {
    final (background, foreground, outline) = _colors(variant);

    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        enabled: onTap != null,
        child: Opacity(
          opacity: onTap != null ? 1 : 0.5,
          child: GrannyTappable(
            onTap: onTap,
            color: background,
            outline: outline,
            minHeight: size,
            minWidth: size,
            child: SizedBox.square(
              dimension: size,
              child: IconTheme(
                data: IconThemeData(color: foreground, size: GrannySizes.icon + 4),
                child: Center(child: icon),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
