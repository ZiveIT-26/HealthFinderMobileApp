import 'package:flutter/services.dart';

import '../../../../l10n/l10n.dart';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_switch.dart';
import 'onboarding_layout.dart';

// Form parts of the onboarding Figma: labelled field, choices, info box,
// switch card, "add" button, consent checkbox and the Google button.

/// Field label (Inter Semi Bold 16).
class OnboardingLabel extends StatelessWidget {
  const OnboardingLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(text, style: AppTextStyles.label.copyWith(fontSize: 16)),
  );
}

/// Label above an outlined text input ("Form field" in Figma).
class OnboardingField extends StatelessWidget {
  const OnboardingField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.suffix,
    this.keyboardType,
    this.inputFormatters,
    this.textCapitalization = TextCapitalization.none,
    this.helper,
    this.maxLines = 1,
  });

  final String label;
  final TextEditingController controller;
  final String? hint;
  final String? suffix;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;

  /// Small text under the field, e.g. where a value came from.
  final String? helper;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OnboardingLabel(label),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          textCapitalization: textCapitalization,
          maxLines: maxLines,
          style: AppTextStyles.body.copyWith(
            fontSize: 16,
            color: AppColors.ink,
          ),
          decoration: onboardingInputDecoration(hint: hint, suffix: suffix),
        ),
        if (helper != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              helper!,
              style: AppTextStyles.body.copyWith(
                color: OnboardingColors.mutedText,
              ),
            ),
          ),
      ],
    );
  }
}

/// White input with the Figma border, also used for dropdown-like rows.
InputDecoration onboardingInputDecoration({String? hint, String? suffix}) {
  OutlineInputBorder border(Color color, double width) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppRadius.field),
    borderSide: BorderSide(color: color, width: width),
  );
  return InputDecoration(
    hintText: hint,
    hintStyle: AppTextStyles.body.copyWith(
      fontSize: 16,
      color: OnboardingColors.mutedText,
    ),
    // Always visible (suffixText shows only while typing): "cm", "kg".
    suffixIcon: suffix == null
        ? null
        : Padding(
            padding: const EdgeInsets.only(right: 14),
            child: Text(
              suffix,
              style: AppTextStyles.body.copyWith(
                fontSize: 16,
                color: OnboardingColors.mutedText,
              ),
            ),
          ),
    suffixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
    filled: true,
    fillColor: AppColors.white,
    isDense: true,
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    enabledBorder: border(OnboardingColors.fieldBorder, 1.5),
    focusedBorder: border(AppColors.colorBrand, 2),
    border: border(OnboardingColors.fieldBorder, 1.5),
  );
}

/// Tappable row that looks like a field: date and dropdown pickers.
class OnboardingPickerField extends StatelessWidget {
  const OnboardingPickerField({
    super.key,
    required this.label,
    required this.value,
    required this.placeholder,
    required this.onTap,
    this.icon = Icons.keyboard_arrow_down,
    this.helper,
  });

  final String label;
  final String? value;
  final String placeholder;
  final VoidCallback onTap;
  final IconData icon;
  final String? helper;

  @override
  Widget build(BuildContext context) {
    final value = this.value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OnboardingLabel(label),
        Material(
          color: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.field),
            side: const BorderSide(
              color: OnboardingColors.fieldBorder,
              width: 1.5,
            ),
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppRadius.field),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      value ?? placeholder,
                      style: AppTextStyles.body.copyWith(
                        fontSize: 16,
                        color: value == null
                            ? OnboardingColors.mutedText
                            : AppColors.ink,
                      ),
                    ),
                  ),
                  Icon(icon, size: 20, color: OnboardingColors.mutedText),
                ],
              ),
            ),
          ),
        ),
        if (helper != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              helper!,
              style: AppTextStyles.body.copyWith(
                color: OnboardingColors.mutedText,
              ),
            ),
          ),
      ],
    );
  }
}

/// Equal-width choices in one row ("Choice / …" in Figma). Tapping the
/// selected one again clears it, so an optional answer can be taken back.
class OnboardingChoices<T> extends StatelessWidget {
  const OnboardingChoices({
    super.key,
    required this.options,
    required this.value,
    required this.onChanged,
    this.label,
  });

  final String? label;
  final List<(T, String)> options;
  final T? value;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (label != null) OnboardingLabel(label!),
        Row(
          spacing: 12,
          children: [
            for (final (option, text) in options)
              Expanded(
                child: _Choice(
                  text,
                  selected: option == value,
                  onTap: () => onChanged(option == value ? null : option),
                ),
              ),
          ],
        ),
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
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? AppColors.colorSoft : AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.field),
          side: BorderSide(
            color: selected
                ? AppColors.colorBrand
                : OnboardingColors.fieldBorder,
            width: selected ? 2 : 1.3,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.field),
          child: SizedBox(
            height: 50,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Text(
                  text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.label.copyWith(
                    fontSize: 16,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Soft purple box with a title and a sentence ("Optional info" in Figma).
class OnboardingInfo extends StatelessWidget {
  const OnboardingInfo({super.key, required this.title, required this.text});

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(15, 12, 15, 14),
      decoration: BoxDecoration(
        color: AppColors.colorSoft,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 6,
        children: [
          Text(title, style: AppTextStyles.label.copyWith(fontSize: 16)),
          Text(
            text,
            style: AppTextStyles.body.copyWith(
              fontSize: 15,
              color: AppColors.ink,
            ),
          ),
        ],
      ),
    );
  }
}

/// Title, sentence and a switch on a soft box ("Notifications switch").
class OnboardingSwitch extends StatelessWidget {
  const OnboardingSwitch({
    super.key,
    required this.title,
    required this.text,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String text;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Container(
        padding: const EdgeInsets.fromLTRB(17, 13, 12, 14),
        decoration: BoxDecoration(
          color: AppColors.colorSoft,
          borderRadius: BorderRadius.circular(AppRadius.field),
        ),
        child: Row(
          spacing: 12,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 6,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.label.copyWith(fontSize: 16.5),
                  ),
                  Text(
                    text,
                    style: AppTextStyles.body.copyWith(
                      fontSize: 15,
                      color: AppColors.ink,
                    ),
                  ),
                ],
              ),
            ),
            AppSwitch(
              value: value,
              onChanged: onChanged,
              inactiveTrackColor: AppColors.white,
            ),
          ],
        ),
      ),
    );
  }
}

/// Outlined "+ Add …" button under a list.
class OnboardingAddButton extends StatelessWidget {
  const OnboardingAddButton(this.label, {super.key, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.field),
        side: const BorderSide(color: AppColors.colorBrand, width: 1.5),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.field),
        child: SizedBox(
          height: 54,
          child: Center(
            child: Text(
              '+   $label',
              style: AppTextStyles.label.copyWith(
                fontSize: 16,
                color: AppColors.colorPressed,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Square checkbox with its text; the whole row toggles it.
class OnboardingCheckbox extends StatelessWidget {
  const OnboardingCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.child,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: InkWell(
        onTap: () => onChanged(!value),
        borderRadius: BorderRadius.circular(AppRadius.field),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Semantics(
              checked: value,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: value ? AppColors.colorBrand : AppColors.white,
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(
                    color: value
                        ? AppColors.colorBrand
                        : OnboardingColors.progressDone,
                    width: 2,
                  ),
                ),
                child: value
                    ? const Icon(
                        Icons.check_rounded,
                        color: AppColors.white,
                        size: 26,
                      )
                    : null,
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 2),
                child: DefaultTextStyle(
                  style: AppTextStyles.body.copyWith(
                    fontSize: 15.5,
                    color: AppColors.ink,
                    height: 1.4,
                  ),
                  child: child,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// White "Continue with Google" button with the official logo, following
/// Google's sign-in branding. [onTap] null shows it disabled.
class GoogleSignInButton extends StatelessWidget {
  const GoogleSignInButton({super.key, required this.onTap, this.busy = false});

  final VoidCallback? onTap;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return Opacity(
      opacity: enabled || busy ? 1 : 0.45,
      child: Material(
        color: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.field),
          side: const BorderSide(
            color: OnboardingColors.fieldBorder,
            width: 1.5,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.field),
          child: SizedBox(
            height: 52,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                if (busy)
                  const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.colorBrand,
                    ),
                  )
                else
                  SvgPicture.asset(
                    'assets/illustrations/google_g.svg',
                    width: 20,
                    height: 20,
                  ),
                Text(
                  busy
                      ? context.l10n.signingIn
                      : context.l10n.continueWithGoogle,
                  style: AppTextStyles.label.copyWith(fontSize: 17),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
