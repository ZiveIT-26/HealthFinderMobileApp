import 'package:material_ui/material_ui.dart';

import '../../../../core/mode/mode_variant.dart';
import '../../../../core/theme/granny_theme.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/widgets/form_fields.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../core/widgets/placeholder_text.dart';
import '../../../../core/widgets/section_title.dart';

/// One list of the medical card (allergies, contacts...), as in the
/// onboarding: title, the entries in one card (a `CardTile` per item, tap to
/// edit) or "Nothing added", and an "Add" button.
class MedicalListSection extends StatelessWidget {
  const MedicalListSection({
    super.key,
    required this.title,
    required this.addLabel,
    required this.onAdd,
    required this.items,
  });

  final String title;

  /// "Add allergy or intolerance".
  final String addLabel;
  final VoidCallback onAdd;
  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      // Same gaps as the rest of the page (SectionList).
      spacing: AppSpacing.l,
      children: [
        SectionTitle(title),
        if (items.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: PlaceholderText(AppLocalizations.of(context).medicalNothingAdded),
          )
        else
          GroupedCard(children: items),
        _AddButton(addLabel, onTap: onAdd),
      ],
    );
  }
}

/// White outlined "+ Add ..." button under a list.
class _AddButton extends StatelessWidget {
  const _AddButton(this.label, {required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final granny = context.isGrannyMode;
    // Dark brand in granny mode: 7:1.
    final color = granny ? AppColors.colorPressed : AppColors.colorBrand;
    return Material(
      color: AppColors.white,
      shape: FieldStyle.shapeOf(context),
      child: InkWell(
        onTap: onTap,
        borderRadius: FieldStyle.radius,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: FieldStyle.heightOf(context)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppSpacing.s,
            children: [
              AppIcon(AppIcons.plus, size: granny ? 24 : 20, color: color),
              Flexible(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: (granny ? GrannyTextStyles.label : AppTextStyles.label).copyWith(color: color),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
