import 'package:flutter/services.dart';

import '../../../../l10n/l10n.dart';

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_switch.dart';
import '../../../onboarding/presentation/widgets/onboarding_controls.dart';
import '../../data/medical_card_repository.dart';
import '../../data/models/medical_records.dart';

// Bottom sheets that add or edit one entry of a medical card list. Used by
// the onboarding and by the medical card screen. Each saves through the
// repository and closes; the lists update from the repository's stream.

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
    title: item == null
        ? context.l10n.addConditionTitle
        : context.l10n.editCondition,
    fields: (_) => [
      OnboardingField(
        label: context.l10n.nameRequired,
        controller: name,
        hint: context.l10n.conditionHint,
        textCapitalization: TextCapitalization.sentences,
      ),
      OnboardingField(
        label: context.l10n.sinceYearOptional,
        controller: since,
        hint: context.l10n.exampleValue('2015'),
        keyboardType: TextInputType.number,
        inputFormatters: _year,
      ),
      OnboardingField(
        label: context.l10n.noteOptional,
        controller: note,
        textCapitalization: TextCapitalization.sentences,
      ),
    ],
    canSave: () => name.text.trim().isNotEmpty,
    save: () => repo.saveCondition(
      ChronicCondition(
        id: item?.id,
        name: name.text.trim(),
        since: _int(since),
        note: _text(note),
      ),
    ),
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
    title: item == null
        ? context.l10n.addAllergyTitle
        : context.l10n.editAllergy,
    fields: (setState) => [
      OnboardingField(
        label: context.l10n.nameRequired,
        controller: name,
        hint: context.l10n.allergyHint,
        textCapitalization: TextCapitalization.sentences,
      ),
      OnboardingChoices<AllergyKind>(
        label: context.l10n.type,
        options: [
          (AllergyKind.allergy, context.l10n.allergy),
          (AllergyKind.intolerance, context.l10n.intolerance),
        ],
        value: kind,
        onChanged: (v) => setState(() => kind = v ?? kind),
      ),
      OnboardingChoices<AllergyCategory>(
        label: context.l10n.category,
        options: [
          (AllergyCategory.medication, context.l10n.categoryMedication),
          (AllergyCategory.food, context.l10n.categoryFood),
          (AllergyCategory.other, context.l10n.other),
        ],
        value: category,
        onChanged: (v) => setState(() => category = v ?? category),
      ),
      OnboardingField(
        label: context.l10n.reactionOptional,
        controller: reaction,
        hint: context.l10n.reactionHint,
        textCapitalization: TextCapitalization.sentences,
      ),
      Text(
        context.l10n.allergyNote,
        style: AppTextStyles.body.copyWith(color: AppColors.secondaryText),
      ),
    ],
    canSave: () => name.text.trim().isNotEmpty,
    save: () => repo.saveAllergy(
      Allergy(
        id: item?.id,
        name: name.text.trim(),
        kind: kind,
        category: category,
        reaction: _text(reaction),
      ),
    ),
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
    title: item == null
        ? context.l10n.addImplantTitle
        : context.l10n.editImplant,
    fields: (_) => [
      OnboardingField(
        label: context.l10n.nameRequired,
        controller: name,
        hint: context.l10n.implantHint,
        textCapitalization: TextCapitalization.sentences,
      ),
      OnboardingField(
        label: context.l10n.noteOptional,
        controller: note,
        textCapitalization: TextCapitalization.sentences,
      ),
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
    title: item == null
        ? context.l10n.addSurgeryTitle
        : context.l10n.editSurgery,
    fields: (_) => [
      OnboardingField(
        label: context.l10n.nameRequired,
        controller: name,
        hint: context.l10n.surgeryHint,
        textCapitalization: TextCapitalization.sentences,
      ),
      OnboardingField(
        label: context.l10n.yearOptional,
        controller: year,
        hint: context.l10n.exampleValue('2019'),
        keyboardType: TextInputType.number,
        inputFormatters: _year,
      ),
      OnboardingField(
        label: context.l10n.noteOptional,
        controller: note,
        textCapitalization: TextCapitalization.sentences,
      ),
    ],
    canSave: () => name.text.trim().isNotEmpty,
    save: () => repo.saveSurgery(
      Surgery(
        id: item?.id,
        name: name.text.trim(),
        year: _int(year),
        note: _text(note),
      ),
    ),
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
    title: item == null
        ? context.l10n.addContactTitle
        : context.l10n.editContact,
    fields: (setState) => [
      OnboardingField(
        label: context.l10n.nameRequired,
        controller: name,
        textCapitalization: TextCapitalization.words,
      ),
      OnboardingField(
        label: context.l10n.relationOptional,
        controller: relation,
        hint: context.l10n.relationHint,
        textCapitalization: TextCapitalization.sentences,
      ),
      OnboardingField(
        label: context.l10n.phoneRequired,
        controller: phone,
        hint: '+421 …',
        keyboardType: TextInputType.phone,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[0-9+ ()-]')),
        ],
      ),
      MergeSemantics(
        child: Row(
          children: [
            Expanded(
              child: Text(
                context.l10n.primaryContact,
                style: AppTextStyles.label.copyWith(fontSize: 16),
              ),
            ),
            AppSwitch(
              value: primary,
              onChanged: (v) => setState(() => primary = v),
            ),
          ],
        ),
      ),
    ],
    canSave: () => name.text.trim().isNotEmpty && phone.text.trim().isNotEmpty,
    save: () => repo.saveContact(
      EmergencyContact(
        id: item?.id,
        name: name.text.trim(),
        relation: _text(relation),
        phone: phone.text.trim(),
        isPrimary: primary,
      ),
    ),
    delete: item?.id == null ? null : () => repo.deleteContact(item!.id!),
    controllers: [name, relation, phone],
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
      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
    ),
    builder: (context) => _EntrySheet(
      title: title,
      fields: fields,
      canSave: canSave,
      save: save,
      delete: delete,
      controllers: controllers,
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
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l10n.couldNotSave)));
    }
  }

  /// A medical record is deleted only after a second, explicit tap.
  Future<void> _confirmDelete(Future<void> Function() delete) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.deleteEntryTitle),
        content: Text(context.l10n.deleteEntryText),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              context.l10n.delete,
              style: TextStyle(color: AppColors.actionPink),
            ),
          ),
        ],
      ),
    );
    if (confirmed == true) await _run(delete);
  }

  @override
  Widget build(BuildContext context) {
    final delete = widget.delete;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            Text(widget.title, style: AppTextStyles.heroName),
            ...widget.fields(setState),
            const SizedBox(height: 4),
            AppButton.text(
              context.l10n.save,
              size: AppButtonSize.large,
              expanded: true,
              onTap: _busy || !widget.canSave()
                  ? null
                  : () => _run(widget.save),
            ),
            if (delete != null)
              AppButton.text(
                context.l10n.delete,
                variant: AppButtonVariant.soft,
                size: AppButtonSize.large,
                expanded: true,
                foregroundColor: AppColors.actionPink,
                onTap: _busy ? null : () => _confirmDelete(delete),
              ),
          ],
        ),
      ),
    );
  }
}
