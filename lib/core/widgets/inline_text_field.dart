import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../mode/mode_variant.dart';
import '../theme/granny_theme.dart';
import '../theme/theme.dart';
import 'design_scale.dart';
import 'form_fields.dart';
import 'placeholder_text.dart';

/// Text input of a form row. Right aligned and borderless next to a label;
/// left aligned in an outlined field box ([FieldStyle]) under a label.
/// Multi-line when [maxLines] is null.
class InlineTextField extends StatefulWidget {
  const InlineTextField({
    super.key,
    required this.controller,
    required this.onChanged,
    this.hint,
    this.textAlign = TextAlign.right,
    this.maxLines = 1,
    this.keyboardType,
    this.inputFormatters,
    this.suffix,
    this.prefill,
    this.textCapitalization = TextCapitalization.none,
  });

  /// Phone number field that starts with the Slovak code.
  const InlineTextField.phone({
    super.key,
    required this.controller,
    required this.onChanged,
    this.hint,
    this.textAlign = TextAlign.right,
  })  : maxLines = 1,
        keyboardType = TextInputType.phone,
        inputFormatters = null,
        suffix = null,
        prefill = '+421 ',
        textCapitalization = TextCapitalization.none;

  final TextEditingController controller;

  /// Gets the trimmed text, or null when it is empty or only [prefill].
  final ValueChanged<String?> onChanged;
  /// Defaults to "Not set".
  final String? hint;
  final TextAlign textAlign;
  final int? maxLines;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;

  /// Unit after the text: "cm", "kg".
  final String? suffix;

  /// Put into an empty field when it gets focus, removed again if nothing
  /// was typed after it.
  final String? prefill;

  /// For names and free text: capital first letter of sentences or words.
  final TextCapitalization textCapitalization;

  @override
  State<InlineTextField> createState() => _InlineTextFieldState();
}

class _InlineTextFieldState extends State<InlineTextField> {
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {}); // Focus outline of the field box.
    final prefill = widget.prefill;
    if (prefill == null) return;
    final controller = widget.controller;
    if (_focus.hasFocus && controller.text.isEmpty) {
      controller.value = TextEditingValue(
        text: prefill,
        selection: TextSelection.collapsed(offset: prefill.length),
      );
    } else if (!_focus.hasFocus && controller.text.trim() == prefill.trim()) {
      controller.clear();
    }
  }

  void _onChanged(String text) {
    final value = text.trim();
    final empty = value.isEmpty || value == widget.prefill?.trim();
    widget.onChanged(empty ? null : value);
  }

  @override
  Widget build(BuildContext context) {
    final alignedRight = widget.textAlign == TextAlign.right;
    final granny = context.isGrannyMode;
    final hintStyle = PlaceholderText.styleOf(context);
    // Typed text keeps its real size; see [UnscaledText].
    final field = UnscaledText(
      child: TextField(
        controller: widget.controller,
        focusNode: _focus,
        textAlign: widget.textAlign,
        maxLines: widget.maxLines,
        keyboardType: widget.keyboardType,
        textCapitalization: widget.textCapitalization,
        inputFormatters: widget.inputFormatters,
        style: switch ((granny, alignedRight)) {
          (true, true) => GrannyTextStyles.label,
          (true, false) => GrannyTextStyles.body,
          (false, true) => AppTextStyles.detailRowValue,
          (false, false) => AppTextStyles.body.copyWith(color: AppColors.ink),
        },
        decoration: InputDecoration.collapsed(
          hintText: widget.hint ?? AppLocalizations.of(context).commonNotSet,
          hintStyle: hintStyle,
        ).copyWith(
          filled: false,
          // In the field box the unit is shown always (see below).
          suffixText: alignedRight ? widget.suffix : null,
          suffixStyle: hintStyle,
          // The app theme gives fields an outline on focus; here the box
          // around the field shows the focus instead.
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
        ),
        onChanged: _onChanged,
      ),
    );
    if (alignedRight) return field;
    final suffix = widget.suffix;
    return Container(
      constraints: BoxConstraints(minHeight: FieldStyle.heightOf(context)),
      alignment: Alignment.centerLeft,
      // Vertical padding for multi-line notes; one line stays centered.
      padding: FieldStyle.padding.copyWith(top: AppSpacing.m, bottom: AppSpacing.m),
      decoration: ShapeDecoration(
        color: AppColors.white,
        shape: FieldStyle.shapeOf(context, active: _focus.hasFocus),
      ),
      child: suffix == null
          ? field
          : Row(
              spacing: AppSpacing.s,
              children: [
                Expanded(child: field),
                UnscaledText(child: Text(suffix, style: hintStyle)),
              ],
            ),
    );
  }
}
