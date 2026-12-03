import 'package:material_ui/material_ui.dart';

import '../mode/mode_variant.dart';
import '../theme/granny_theme.dart';
import '../theme/theme.dart';

/// Muted text for a missing value: "Not set", "Nothing added". Quieter than
/// the field labels, so empty data does not stand out.
class PlaceholderText extends StatelessWidget {
  const PlaceholderText(this.text, {super.key, this.textAlign});

  final String text;
  final TextAlign? textAlign;

  /// Also used as the hint of empty input fields.
  static TextStyle get style => AppTextStyles.body.copyWith(
        color: AppColors.secondaryText.withValues(alpha: 0.6),
      );

  /// [style] in the current mode. In granny mode 18 px and without the
  /// transparency: "Not set" is information, so it needs 7:1 too.
  static TextStyle styleOf(BuildContext context) => context.isGrannyMode
      ? GrannyTextStyles.body.copyWith(color: GrannyColors.text)
      : style;

  @override
  Widget build(BuildContext context) =>
      Text(text, textAlign: textAlign, style: styleOf(context));
}
