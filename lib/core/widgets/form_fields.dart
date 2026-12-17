import 'package:material_ui/material_ui.dart';

import '../mode/mode_variant.dart';
import '../theme/granny_theme.dart';
import '../theme/theme.dart';
import '../../l10n/app_localizations.dart';
import 'design_scale.dart';
import 'granny/granny_button.dart';
import 'placeholder_text.dart';

/// Look of an outlined form field (the onboarding "Input / Base"): white,
/// 12 px corners, a soft outline that turns brand purple on focus. Shared by
/// text inputs ([InlineTextField]), [PickerField] and [ChoiceGroup].
///
/// Rule: an outline only on a white field. A field with a colored fill
/// (selected choice, read-only value) has no outline.
abstract final class FieldStyle {
  static const height = 46.0;
  static const padding = EdgeInsets.symmetric(horizontal: AppSpacing.m);

  /// Field with 36 px buttons at the end (chat, Home cards, search):
  /// 5 px around the buttons makes it 46 high, as in Figma.
  static const actionPadding = EdgeInsets.fromLTRB(AppSpacing.m, 5, 5, 5);
  static const radius = BorderRadius.all(Radius.circular(AppRadius.field));

  static BorderSide border({bool active = false}) => BorderSide(
        color: active ? AppColors.actionPurple : AppColors.fieldBorder,
        width: active ? 2 : 1.5,
      );

  static ShapeBorder shape({bool active = false}) =>
      RoundedRectangleBorder(borderRadius: radius, side: border(active: active));

  /// Typed or picked value.
  static TextStyle get value => AppTextStyles.body.copyWith(color: AppColors.ink);

  // In granny mode fields are 55 high, with 18 px text and an outline that
  // is visible at rest (3:1).

  static double heightOf(BuildContext context) =>
      context.isGrannyMode ? GrannySizes.control : height;

  static TextStyle valueOf(BuildContext context) =>
      context.isGrannyMode ? GrannyTextStyles.body : value;

  static ShapeBorder shapeOf(BuildContext context, {bool active = false}) {
    if (!context.isGrannyMode) return shape(active: active);
    return RoundedRectangleBorder(
      borderRadius: radius,
      side: BorderSide(
        color: active ? AppColors.actionPurple : GrannyColors.outline,
        width: active ? GrannySizes.focusWidth : 2,
      ),
    );
  }
}

/// Form field with a label above and an optional [helper] note below:
/// "Name", the input, "From your Google account".
class LabeledField extends StatelessWidget {
  const LabeledField({
    super.key,
    required this.label,
    required this.child,
    this.helper,
  });

  final String label;
  final Widget child;
  final String? helper;

  @override
  Widget build(BuildContext context) {
    final granny = context.isGrannyMode;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s,
      children: [
        Text(label, style: granny ? GrannyTextStyles.label : AppTextStyles.fieldLabel),
        child,
        if (helper case final helper?)
          Text(
            helper,
            style: granny
                ? GrannyTextStyles.body.copyWith(color: GrannyColors.text)
                : AppTextStyles.body,
          ),
      ],
    );
  }
}

/// Field that opens a picker (date, map, list) instead of typing: the
/// [value] or a [placeholder], and an [icon] at the end. With [onClear] a
/// set value gets a cross that removes it. Without [onTap] it is read-only.
class PickerField extends StatelessWidget {
  const PickerField({
    super.key,
    required this.value,
    required this.onTap,
    this.placeholder,
    this.icon = Icons.keyboard_arrow_down,
    this.onClear,
  });

  final String? value;
  /// Defaults to "Not set".
  final String? placeholder;
  final VoidCallback? onTap;
  final IconData? icon;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final value = this.value;
    final readOnly = onTap == null;
    return Material(
      // A read-only value sits on a soft fill, without an outline.
      color: readOnly ? AppColors.colorSoft : AppColors.white,
      shape: readOnly
          ? const RoundedRectangleBorder(borderRadius: FieldStyle.radius)
          : FieldStyle.shapeOf(context),
      child: InkWell(
        onTap: onTap,
        borderRadius: FieldStyle.radius,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: FieldStyle.heightOf(context)),
          child: Padding(
            padding: FieldStyle.padding.copyWith(right: AppSpacing.xxs),
            child: Row(
              spacing: AppSpacing.xxs,
              children: [
                Expanded(
                  child: UnscaledText(
                    child: value == null
                        ? PlaceholderText(placeholder ?? l10n.commonNotSet)
                        : Text(value, style: FieldStyle.valueOf(context)),
                  ),
                ),
                if (value != null && onClear != null && context.isGrannyMode)
                  GrannyIconButton(
                    icon: const Icon(Icons.close),
                    tooltip: l10n.commonClear,
                    variant: GrannyButtonVariant.text,
                    onTap: onClear,
                  )
                else if (value != null && onClear != null)
                  IconButton(
                    onPressed: onClear,
                    tooltip: l10n.commonClear,
                    visualDensity: VisualDensity.compact,
                    icon: const Icon(Icons.close, size: 18, color: AppColors.secondaryText),
                  )
                else if (icon case final icon?)
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.s),
                    child: Icon(
                      icon,
                      size: context.isGrannyMode ? 24 : 20,
                      color: AppColors.secondaryText,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Row of equal-width choices, one at most selected: "Female / Male /
/// Other". With [allowNone] tapping the selected one clears it; without it
/// one option always stays selected (language, theme).
class ChoiceGroup<T> extends StatelessWidget {
  const ChoiceGroup({
    super.key,
    required this.options,
    required this.value,
    required this.onChanged,
    this.allowNone = true,
  });

  final List<(T, String)> options;
  final T? value;
  final ValueChanged<T?> onChanged;
  final bool allowNone;

  @override
  Widget build(BuildContext context) {
    Widget choice(T option, String text) => _Choice(
          text,
          selected: option == value,
          onTap: () {
            if (option != value) {
              onChanged(option);
            } else if (allowNone) {
              onChanged(null);
            }
          },
        );

    // Granny mode: each choice as wide as its label, moving to the next line
    // when they don't fit, so a word is never split.
    if (context.isGrannyMode) {
      return Wrap(
        spacing: GrannySizes.gapSmall,
        runSpacing: GrannySizes.gapSmall,
        children: [for (final (option, text) in options) choice(option, text)],
      );
    }
    return Row(
      spacing: AppSpacing.m,
      children: [
        for (final (option, text) in options) Expanded(child: choice(option, text)),
      ],
    );
  }
}

class _Choice extends StatelessWidget {
  const _Choice(this.text, {required this.selected, required this.onTap});

  final String text;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    if (context.isGrannyMode) return _grannyChoice();
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        // Selected: soft fill only, no outline.
        color: selected ? AppColors.colorSoft : AppColors.white,
        shape: selected
            ? const RoundedRectangleBorder(borderRadius: FieldStyle.radius)
            : FieldStyle.shape(),
        child: InkWell(
          onTap: onTap,
          borderRadius: FieldStyle.radius,
          child: SizedBox(
            height: FieldStyle.height,
            child: Center(
              child: UnscaledText(
                child: Text(
                  text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.label,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Granny mode: 55 high, an outline at rest (3:1), and a check mark on
  /// the selected one, so it is not shown by the fill color alone. The
  /// label wraps instead of being cut at large text sizes.
  Widget _grannyChoice() {
    final radius = BorderRadius.circular(GrannySizes.fieldRadius);
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? GrannyColors.soft : GrannyColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(
            color: selected ? GrannyColors.actionOnSoft : GrannyColors.outline,
            width: 2,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: GrannySizes.control),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: GrannySizes.gap, vertical: AppSpacing.s),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: AppSpacing.xxs,
                children: [
                  if (selected)
                    const Icon(Icons.check, size: 20, color: GrannyColors.actionOnSoft),
                  Flexible(
                    child: Text(
                      text,
                      textAlign: TextAlign.center,
                      style: GrannyTextStyles.label,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
