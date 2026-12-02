import 'package:material_ui/material_ui.dart';

import '../../theme/granny_theme.dart';

/// Text field of the granny screens (Figma "Base field"): white, 55 high,
/// an outline that is visible at rest (3:1) and thicker in the brand color
/// on focus. The [label] is shown above the field, not only as a hint,
/// so it stays visible while typing.
class GrannyTextField extends StatelessWidget {
  const GrannyTextField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.focusNode,
    this.enabled = true,
    this.maxLines = 1,
    this.textInputAction,
    this.keyboardType,
    this.onSubmitted,
    this.showLabel = true,
  });

  final TextEditingController controller;

  /// Visible label and the name read by screen readers.
  final String label;
  final String? hint;
  final FocusNode? focusNode;
  final bool enabled;

  /// More than 1 grows the field up to this many lines.
  final int maxLines;
  final TextInputAction? textInputAction;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onSubmitted;

  /// False keeps [label] for screen readers only, when a heading right
  /// above already says it.
  final bool showLabel;

  static OutlineInputBorder _border(Color color, double width) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(GrannySizes.fieldRadius),
        borderSide: BorderSide(color: color, width: width),
      );

  @override
  Widget build(BuildContext context) {
    final field = TextField(
      controller: controller,
      focusNode: focusNode,
      enabled: enabled,
      minLines: 1,
      maxLines: maxLines,
      keyboardType: keyboardType ?? (maxLines > 1 ? TextInputType.multiline : TextInputType.text),
      textInputAction: textInputAction,
      textCapitalization: TextCapitalization.sentences,
      onSubmitted: onSubmitted,
      cursorColor: GrannyColors.action,
      style: GrannyTextStyles.body,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GrannyTextStyles.body.copyWith(color: GrannyColors.text),
        filled: true,
        fillColor: GrannyColors.surface,
        isDense: true,
        constraints: const BoxConstraints(minHeight: GrannySizes.control),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: _border(GrannyColors.outline, 2),
        enabledBorder: _border(GrannyColors.outline, 2),
        disabledBorder: _border(GrannyColors.outline.withValues(alpha: 0.5), 2),
        focusedBorder: _border(GrannyColors.action, GrannySizes.focusWidth),
      ),
    );

    // The name read by screen readers, also when the label is hidden.
    final named = Semantics(label: label, child: field);
    if (!showLabel) return named;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: GrannySizes.gapSmall,
      children: [
        // Visual only: the field above already carries the name.
        ExcludeSemantics(child: Text(label, style: GrannyTextStyles.label)),
        named,
      ],
    );
  }
}
