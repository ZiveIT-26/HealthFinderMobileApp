import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/mode/mode_variant.dart';
import '../../../../core/theme/granny_theme.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_snack_bar.dart';
import '../../../../core/widgets/confirm_delete.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/design_scale.dart';
import '../../../../core/widgets/form_fields.dart';
import '../../../../core/widgets/granny/granny_button.dart';
import '../../../../core/widgets/granny/granny_layout.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../core/widgets/inline_text_field.dart';
import '../../../profile/presentation/widgets/settings_controls.dart';
import '../../data/medical_card_repository.dart';
import '../../data/models/medical_records.dart';

// Bottom sheets that add or edit one entry of a medical card list (ported
// from the onboarding prototype, in the app's form style). Each saves
// through the repository and closes; the lists update from its stream.

Future<void> showConditionSheet(
  BuildContext context,
  MedicalCardRepository repo, [
  ChronicCondition? item,
]) {
  final name = TextEditingController(text: item?.name);
  final since = TextEditingController(text: item?.since?.toString());
  final note = TextEditingController(text: item?.note);
  return _show(
    context,
    title: item == null ? 'Add condition' : 'Edit condition',
    fields: (_) => [
      _field('Name', name, required: true, hint: 'e.g. Asthma', capitalize: true),
      _field('Since (year)', since, hint: 'e.g. 2015', formatters: _year),
      _field('Note', note, capitalize: true),
    ],
    canSave: () => name.text.trim().isNotEmpty,
    save: () => repo.saveCondition(ChronicCondition(
      id: item?.id,
      name: name.text.trim(),
      since: _int(since),
      note: _text(note),
    )),
    delete: item?.id == null ? null : () => repo.deleteCondition(item!.id!),
    controllers: [name, since, note],
  );
}

Future<void> showAllergySheet(
  BuildContext context,
  MedicalCardRepository repo, [
  Allergy? item,
]) {
  final name = TextEditingController(text: item?.name);
  final reaction = TextEditingController(text: item?.reaction);
  var kind = item?.kind ?? AllergyKind.allergy;
  var category = item?.category ?? AllergyCategory.medication;
  return _show(
    context,
    title: item == null ? 'Add allergy' : 'Edit allergy',
    fields: (setState) => [
      _field('Name', name, required: true, hint: 'e.g. Penicillin', capitalize: true),
      LabeledField(
        label: 'Type',
        helper: 'An allergy can cause a severe reaction, an intolerance cannot.',
        child: ChoiceGroup<AllergyKind>(
          options: const [
            (AllergyKind.allergy, 'Allergy'),
            (AllergyKind.intolerance, 'Intolerance'),
          ],
          value: kind,
          allowNone: false,
          onChanged: (v) => setState(() => kind = v ?? kind),
        ),
      ),
      LabeledField(
        label: 'Category',
        child: ChoiceGroup<AllergyCategory>(
          options: const [
            (AllergyCategory.medication, 'Medication'),
            (AllergyCategory.food, 'Food'),
            (AllergyCategory.other, 'Other'),
          ],
          value: category,
          allowNone: false,
          onChanged: (v) => setState(() => category = v ?? category),
        ),
      ),
      _field('Reaction', reaction, hint: 'e.g. Rash', capitalize: true),
    ],
    canSave: () => name.text.trim().isNotEmpty,
    save: () => repo.saveAllergy(Allergy(
      id: item?.id,
      name: name.text.trim(),
      kind: kind,
      category: category,
      reaction: _text(reaction),
    )),
    delete: item?.id == null ? null : () => repo.deleteAllergy(item!.id!),
    controllers: [name, reaction],
  );
}

Future<void> showImplantSheet(
  BuildContext context,
  MedicalCardRepository repo, [
  Implant? item,
]) {
  final name = TextEditingController(text: item?.name);
  final note = TextEditingController(text: item?.note);
  return _show(
    context,
    title: item == null ? 'Add implant or device' : 'Edit implant or device',
    fields: (_) => [
      _field('Name', name, required: true, hint: 'e.g. Pacemaker', capitalize: true),
      _field('Note', note, capitalize: true),
    ],
    canSave: () => name.text.trim().isNotEmpty,
    save: () => repo.saveImplant(
      Implant(id: item?.id, name: name.text.trim(), note: _text(note)),
    ),
    delete: item?.id == null ? null : () => repo.deleteImplant(item!.id!),
    controllers: [name, note],
  );
}

Future<void> showSurgerySheet(
  BuildContext context,
  MedicalCardRepository repo, [
  Surgery? item,
]) {
  final name = TextEditingController(text: item?.name);
  final year = TextEditingController(text: item?.year?.toString());
  final note = TextEditingController(text: item?.note);
  return _show(
    context,
    title: item == null ? 'Add surgery' : 'Edit surgery',
    fields: (_) => [
      _field('Name', name, required: true, hint: 'e.g. Appendectomy', capitalize: true),
      _field('Year', year, hint: 'e.g. 2019', formatters: _year),
      _field('Note', note, capitalize: true),
    ],
    canSave: () => name.text.trim().isNotEmpty,
    save: () => repo.saveSurgery(Surgery(
      id: item?.id,
      name: name.text.trim(),
      year: _int(year),
      note: _text(note),
    )),
    delete: item?.id == null ? null : () => repo.deleteSurgery(item!.id!),
    controllers: [name, year, note],
  );
}

Future<void> showContactSheet(
  BuildContext context,
  MedicalCardRepository repo, [
  EmergencyContact? item,
]) {
  final name = TextEditingController(text: item?.name);
  final relation = TextEditingController(text: item?.relation);
  final phone = TextEditingController(text: item?.phone);
  var primary = item?.isPrimary ?? false;
  return _show(
    context,
    title: item == null ? 'Add emergency contact' : 'Edit emergency contact',
    fields: (setState) => [
      _field('Name', name, required: true, capitalize: true),
      _field('Relation', relation, hint: 'e.g. Mother', capitalize: true),
      _Label(
        'Phone',
        required: true,
        child: InlineTextField.phone(
          controller: phone,
          textAlign: TextAlign.left,
          onChanged: (_) {},
        ),
      ),
      // A switch row, as in Settings.
      GroupedCard(children: [
        SettingsSwitchTile(
          title: 'Primary contact',
          subtitle: 'Called first in an emergency',
          value: primary,
          onChanged: (v) => setState(() => primary = v),
        ),
      ]),
    ],
    canSave: () => name.text.trim().isNotEmpty && _phone(phone) != null,
    save: () => repo.saveContact(EmergencyContact(
      id: item?.id,
      name: name.text.trim(),
      relation: _text(relation),
      phone: _phone(phone)!,
      isPrimary: primary,
    )),
    delete: item?.id == null ? null : () => repo.deleteContact(item!.id!),
    controllers: [name, relation, phone],
  );
}

/// [LabeledField] that marks a [required] field in granny mode, so it is
/// clear why "Save" is not available yet.
class _Label extends StatelessWidget {
  const _Label(this.label, {required this.child, this.required = false});

  final String label;
  final Widget child;
  final bool required;

  @override
  Widget build(BuildContext context) => LabeledField(
        label: required && context.isGrannyMode ? '$label (required)' : label,
        child: child,
      );
}

/// Labeled text input of a sheet. Changes are read from [controller].
Widget _field(
  String label,
  TextEditingController controller, {
  String hint = 'Not set',
  bool capitalize = false,
  bool required = false,
  List<TextInputFormatter>? formatters,
}) {
  return _Label(
    label,
    required: required,
    child: InlineTextField(
      controller: controller,
      textAlign: TextAlign.left,
      hint: hint,
      keyboardType: formatters == null ? null : TextInputType.number,
      inputFormatters: formatters,
      textCapitalization:
          capitalize ? TextCapitalization.sentences : TextCapitalization.none,
      onChanged: (_) {},
    ),
  );
}

final _year = [
  FilteringTextInputFormatter.digitsOnly,
  LengthLimitingTextInputFormatter(4),
];

String? _text(TextEditingController c) {
  final text = c.text.trim();
  return text.isEmpty ? null : text;
}

int? _int(TextEditingController c) => int.tryParse(c.text.trim());

/// The number, or null when only the "+421" prefill is there.
String? _phone(TextEditingController c) {
  final text = c.text.trim();
  return text.isEmpty || text == '+421' ? null : text;
}

Future<void> _show(
  BuildContext context, {
  required String title,
  required List<Widget> Function(StateSetter setState) fields,
  required bool Function() canSave,
  required Future<Object?> Function() save,
  required Future<void> Function()? delete,
  required List<TextEditingController> controllers,
}) async {
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    backgroundColor: AppColors.canvas,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.card)),
    ),
    // Real text size, as the medical card page.
    builder: (context) => UnscaledText(
      child: _EntrySheet(
      title: title,
      fields: fields,
      canSave: canSave,
      save: save,
      delete: delete,
      controllers: controllers,
      ),
    ),
  );
  // The sheet disposes the controllers once it is gone (not here: its
  // closing animation still uses them).
}

class _EntrySheet extends StatefulWidget {
  const _EntrySheet({
    required this.title,
    required this.fields,
    required this.canSave,
    required this.save,
    required this.delete,
    required this.controllers,
  });

  final String title;
  final List<Widget> Function(StateSetter setState) fields;
  final bool Function() canSave;
  final Future<Object?> Function() save;
  final Future<void> Function()? delete;
  final List<TextEditingController> controllers;

  @override
  State<_EntrySheet> createState() => _EntrySheetState();
}

class _EntrySheetState extends State<_EntrySheet> {
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    // Re-check "Save" as required fields are typed.
    for (final c in widget.controllers) {
      c.addListener(_changed);
    }
  }

  @override
  void dispose() {
    for (final c in widget.controllers) {
      c
        ..removeListener(_changed)
        ..dispose();
    }
    super.dispose();
  }

  void _changed() => setState(() {});

  Future<void> _run(Future<Object?> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
      if (mounted) Navigator.of(context).pop();
    } catch (error) {
      debugPrint('Could not save the entry: $error');
      if (!mounted) return;
      setState(() => _busy = false);
      showAppSnackBar(context, 'Oops, something went wrong. Please try again.');
    }
  }

  /// A medical record is deleted only after a second, explicit tap.
  Future<void> _confirmDelete(Future<void> Function() delete) async {
    final confirmed = await confirmDelete(
      context,
      title: 'Delete this entry?',
      message: "It can't be restored.",
    );
    if (confirmed) await _run(delete);
  }

  @override
  Widget build(BuildContext context) {
    final delete = widget.delete;
    final granny = context.isGrannyMode;
    final onSave = _busy || !widget.canSave() ? null : () => _run(widget.save);
    final onDelete =
        delete == null || _busy ? null : () => _confirmDelete(delete);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        // Above the system navigation bar too (the sheet's safe area covers
        // only the top and sides).
        padding: EdgeInsets.fromLTRB(
          AppSpacing.screen,
          0,
          AppSpacing.screen,
          AppSpacing.screen + MediaQuery.paddingOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.l,
          children: [
            if (granny)
              // A visible close button: the drag handle alone is a gesture.
              Row(
                spacing: GrannySizes.gapSmall,
                children: [
                  Expanded(child: GrannyHeading(widget.title, large: true)),
                  GrannyIconButton(
                    icon: const Icon(Icons.close),
                    tooltip: 'Close',
                    onTap: () => Navigator.of(context).pop(),
                  ),
                ],
              )
            else
              Text(widget.title, style: AppTextStyles.pageTitle),
            ...widget.fields(setState),
            if (granny) ...[
              GrannyButton(label: 'Save', onTap: onSave),
              if (delete != null)
                GrannyButton(
                  label: 'Delete',
                  variant: GrannyButtonVariant.danger,
                  onTap: onDelete,
                ),
            ] else ...[
            AppButton.text(
              'Save',
              size: AppButtonSize.large,
              expanded: true,
              onTap: onSave,
            ),
            if (delete != null)
              AppButton.text(
                'Delete',
                variant: AppButtonVariant.soft,
                size: AppButtonSize.large,
                expanded: true,
                // Destructive: soft pink, as "Delete account".
                backgroundColor: AppColors.pinkSoft,
                foregroundColor: AppColors.actionPink,
                onTap: onDelete,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
