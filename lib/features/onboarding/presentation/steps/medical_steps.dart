import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../../core/data/repositories.dart';
import '../../../../core/formatting/dates.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/card_tile.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../core/widgets/tag.dart';
import '../../../medical_card/data/medical_card_repository.dart';
import '../../../medical_card/data/models/medical_card.dart';
import '../../../medical_card/data/models/medical_card_data.dart';
import '../../../medical_card/data/models/medical_records.dart';
import '../../../medical_card/presentation/widgets/medical_entry_sheets.dart';
import '../../../profile/data/models/personal_info.dart';
import '../../../profile/presentation/widgets/settings_controls.dart';
import '../onboarding_screen.dart';
import '../widgets/onboarding_controls.dart';
import '../widgets/onboarding_layout.dart';
import '../../../../l10n/app_localizations.dart';

/// Reads the card once, for the steps that edit its single values.
mixin _CardDraft<W extends StatefulWidget> on State<W> {
  MedicalCard? card;
  bool busy = false;
  bool _loading = false;

  MedicalCardRepository get repo => RepositoriesScope.of(context).medicalCard;

  void onLoaded(MedicalCard card) {}

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loading) return;
    _loading = true;
    repo.get().then((data) {
      if (!mounted) return;
      setState(() => card = data.card);
      onLoaded(data.card);
    });
  }

  Future<void> saveAndContinue(StepNav nav, MedicalCard updated) async {
    setState(() => busy = true);
    final repo = this.repo;
    if (!await trySave(context, () => repo.saveCard(updated))) {
      if (mounted) setState(() => busy = false);
      return;
    }
    await nav.done();
  }
}

class MedicalBasicsStep extends StatefulWidget {
  const MedicalBasicsStep({super.key, required this.nav});

  final StepNav nav;

  @override
  State<MedicalBasicsStep> createState() => _MedicalBasicsStepState();
}

class _MedicalBasicsStepState extends State<MedicalBasicsStep> with _CardDraft {
  final _insurer = TextEditingController();
  final _gpName = TextEditingController();
  final _gpPhone = TextEditingController();
  BloodType? _blood;
  InsuranceCompany? _company;

  @override
  void onLoaded(MedicalCard card) {
    _blood = card.bloodType;
    _company = card.insuranceCompany;
    _insurer.text = card.insuranceCompanyOther ?? '';
    _gpName.text = card.gpName ?? '';
    _gpPhone.text = card.gpPhone ?? '';
  }

  @override
  void dispose() {
    _insurer.dispose();
    _gpName.dispose();
    _gpPhone.dispose();
    super.dispose();
  }

  Future<void> _pickBlood() async {
    final picked = await showOptionsSheet<BloodType?>(
      context: context,
      title: AppLocalizations.of(context).medicalBloodType,
      options: [
        SheetOption(null, AppLocalizations.of(context).onboardingDontKnow),
        for (final type in BloodType.values) SheetOption(type, type.label),
      ],
      selected: _blood,
    );
    if (picked != null) setState(() => _blood = picked.value);
  }

  String? _text(TextEditingController c) =>
      c.text.trim().isEmpty ? null : c.text.trim();

  @override
  Widget build(BuildContext context) {
    final card = this.card;
    return widget.nav.layout(
      context,
      name: AppLocalizations.of(context).onboardingMedicalSection,
      title: AppLocalizations.of(context).onboardingMedBasicsTitle,
      description: AppLocalizations.of(context).onboardingMedBasicsDescription,
      children: [
        OnboardingPickerField(
          label: AppLocalizations.of(context).medicalBloodType,
          value: _blood?.label,
          placeholder: AppLocalizations.of(context).onboardingSelectBloodType,
          onTap: _pickBlood,
        ),
        OnboardingChoices<InsuranceCompany>(
          label: AppLocalizations.of(context).medicalHealthInsurance,
          options: [for (final c in InsuranceCompany.values) (c, c.label(AppLocalizations.of(context)))],
          value: _company,
          onChanged: (v) => setState(() => _company = v),
        ),
        if (_company == InsuranceCompany.other)
          OnboardingField(
            label: AppLocalizations.of(context).onboardingOtherInsurer,
            controller: _insurer,
            hint: AppLocalizations.of(context).onboardingOtherInsurerHint,
            textCapitalization: TextCapitalization.words,
          ),
        OnboardingField(
          label: AppLocalizations.of(context).onboardingGpName,
          controller: _gpName,
          hint: AppLocalizations.of(context).onboardingGpNameHint,
          textCapitalization: TextCapitalization.words,
        ),
        OnboardingField(
          label: AppLocalizations.of(context).onboardingGpPhone,
          controller: _gpPhone,
          hint: '+421 …',
          keyboardType: TextInputType.phone,
        ),
        OnboardingInfo(
          title: AppLocalizations.of(context).onboardingPrivateMedicalTitle,
          text: AppLocalizations.of(context).onboardingPrivateMedicalText,
        ),
      ],
      primary: OnboardingLayout.continueButton(
        onTap: busy || card == null
            ? null
            : () => saveAndContinue(
                widget.nav,
                card.copyWith(
                  bloodType: _blood,
                  insuranceCompany: _company,
                  insuranceCompanyOther: _company == InsuranceCompany.other
                      ? _text(_insurer)
                      : null,
                  gpName: _text(_gpName),
                  gpPhone: _text(_gpPhone),
                ),
              ),
      ),
    );
  }
}

class MedicalDetailsStep extends StatefulWidget {
  const MedicalDetailsStep({super.key, required this.nav});

  final StepNav nav;

  @override
  State<MedicalDetailsStep> createState() => _MedicalDetailsStepState();
}

class _MedicalDetailsStepState extends State<MedicalDetailsStep>
    with _CardDraft {
  final _notes = TextEditingController();
  Sex? _sex;

  /// null: not answered (the stored due date is kept).
  bool? _pregnant;
  DateTime? _dueDate;
  bool _stepFree = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    RepositoriesScope.of(context).personalInfo.get().then((info) {
      if (mounted) setState(() => _sex = info.sex);
    });
  }

  @override
  void onLoaded(MedicalCard card) {
    final today = DateTime.now();
    if (card.isPregnantOn(today)) {
      _pregnant = true;
      _dueDate = card.pregnancyDueDate;
    }
    _stepFree = card.needsStepFreeAccess;
    _notes.text = card.notes ?? '';
  }

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  Future<void> _pickDueDate() async {
    final today = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? today.add(const Duration(days: 120)),
      firstDate: today,
      lastDate: today.add(const Duration(days: 300)),
      helpText: AppLocalizations.of(context).onboardingExpectedDueDate,
    );
    if (picked != null) setState(() => _dueDate = picked);
  }

  @override
  Widget build(BuildContext context) {
    final card = this.card;
    final askPregnancy = _sex == Sex.female;
    // A "Yes" needs its date: there is nothing else to store.
    final missingDate = askPregnancy && _pregnant == true && _dueDate == null;
    final due = _dueDate;

    return widget.nav.layout(
      context,
      name: AppLocalizations.of(context).onboardingMedicalSection,
      title: AppLocalizations.of(context).onboardingMedDetailsTitle,
      description: AppLocalizations.of(context).onboardingMedDetailsDescription,
      children: [
        if (askPregnancy) ...[
          OnboardingChoices<bool>(
            label: AppLocalizations.of(context).onboardingArePregnant,
            options: [(true, AppLocalizations.of(context).onboardingYes), (false, AppLocalizations.of(context).onboardingNo)],
            value: _pregnant,
            onChanged: (v) => setState(() => _pregnant = v),
          ),
          if (_pregnant == true)
            OnboardingPickerField(
              label: AppLocalizations.of(context).onboardingExpectedDueDateRequired,
              value: due == null ? null : formatDate(due, AppLocalizations.of(context).localeName),
              placeholder: AppLocalizations.of(context).onboardingChooseDate,
              icon: Icons.calendar_today_outlined,
              onTap: _pickDueDate,
              helper: AppLocalizations.of(context).onboardingDueDateHelper,
            ),
        ],
        OnboardingSwitch(
          title: AppLocalizations.of(context).medicalStepFreeAccess,
          text: AppLocalizations.of(context).onboardingStepFreeText,
          value: _stepFree,
          onChanged: (v) => setState(() => _stepFree = v),
        ),
        OnboardingField(
          label: AppLocalizations.of(context).onboardingNotesOptional,
          controller: _notes,
          hint: AppLocalizations.of(context).onboardingNotesHint,
          maxLines: 3,
          textCapitalization: TextCapitalization.sentences,
        ),
      ],
      primary: OnboardingLayout.continueButton(
        onTap: busy || card == null || missingDate
            ? null
            : () => saveAndContinue(
                widget.nav,
                card.copyWith(
                  pregnancyDueDate: !askPregnancy || _pregnant == null
                      ? card.pregnancyDueDate
                      : (_pregnant! ? _dueDate : null),
                  needsStepFreeAccess: _stepFree,
                  notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
                ),
              ),
      ),
    );
  }
}

/// Watches the card's lists for the list steps.
mixin _CardLists<W extends StatefulWidget> on State<W> {
  StreamSubscription<MedicalCardData>? _sub;
  MedicalCardData? data;

  MedicalCardRepository get repo => RepositoriesScope.of(context).medicalCard;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sub ??= repo.watch().listen((d) => setState(() => data = d));
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}

/// A list title, its entries (tap to edit) and "+ Add …".
class _ListBlock extends StatelessWidget {
  const _ListBlock({
    required this.title,
    required this.entries,
    required this.addLabel,
    required this.onAdd,
  });

  final String title;
  final List<Widget> entries;
  final String addLabel;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        Text(title, style: AppTextStyles.title),
        if (entries.isNotEmpty) GroupedCard(children: entries),
        OnboardingAddButton(addLabel, onTap: onAdd),
      ],
    );
  }
}

String _categoryLabel(BuildContext context, AllergyCategory category) =>
    switch (category) {
      AllergyCategory.medication => AppLocalizations.of(context).medicalCategoryMedication,
      AllergyCategory.food => AppLocalizations.of(context).medicalCategoryFood,
      AllergyCategory.other => AppLocalizations.of(context).medicalCategoryOther,
    };

String? _details(List<String?> parts) {
  final text = parts.whereType<String>().where((p) => p.isNotEmpty).join(' · ');
  return text.isEmpty ? null : text;
}

class HealthHistoryStep extends StatefulWidget {
  const HealthHistoryStep({super.key, required this.nav});

  final StepNav nav;

  @override
  State<HealthHistoryStep> createState() => _HealthHistoryStepState();
}

class _HealthHistoryStepState extends State<HealthHistoryStep> with _CardLists {
  @override
  Widget build(BuildContext context) {
    final data = this.data;
    return widget.nav.layout(
      context,
      name: AppLocalizations.of(context).onboardingMedicalSection,
      title: AppLocalizations.of(context).onboardingHistoryTitle,
      description: AppLocalizations.of(context).onboardingHistoryDescription,
      children: [
        _ListBlock(
          title: AppLocalizations.of(context).medicalConditionsTitle,
          entries: [
            for (final c in data?.conditions ?? const [])
              CardTile(
                title: c.name,
                subtitle: _details([
                  if (c.since != null) AppLocalizations.of(context).medicalSince(c.since!),
                  c.note,
                ]),
                onTap: () => showConditionSheet(context, repo, c),
              ),
          ],
          addLabel: AppLocalizations.of(context).medicalAddCondition,
          onAdd: () => showConditionSheet(context, repo),
        ),
        _ListBlock(
          title: AppLocalizations.of(context).onboardingAllergiesIntolerances,
          entries: [
            for (final a in data?.allergies ?? const [])
              CardTile(
                title: a.name,
                subtitle: _details([
                  _categoryLabel(context, a.category),
                  a.reaction,
                ]),
                trailing: Tag(
                  a.kind == AllergyKind.allergy
                      ? AppLocalizations.of(context).medicalKindAllergy
                      : AppLocalizations.of(context).medicalKindIntolerance,
                ),
                onTap: () => showAllergySheet(context, repo, a),
              ),
          ],
          addLabel: AppLocalizations.of(context).medicalAddAllergy,
          onAdd: () => showAllergySheet(context, repo),
        ),
      ],
      primary: OnboardingLayout.continueButton(onTap: widget.nav.done),
    );
  }
}

class ImplantsSurgeriesStep extends StatefulWidget {
  const ImplantsSurgeriesStep({super.key, required this.nav});

  final StepNav nav;

  @override
  State<ImplantsSurgeriesStep> createState() => _ImplantsSurgeriesStepState();
}

class _ImplantsSurgeriesStepState extends State<ImplantsSurgeriesStep>
    with _CardLists {
  @override
  Widget build(BuildContext context) {
    final data = this.data;
    return widget.nav.layout(
      context,
      name: AppLocalizations.of(context).onboardingMedicalSection,
      title: AppLocalizations.of(context).onboardingImplantsTitle,
      description: AppLocalizations.of(context).onboardingImplantsDescription,
      children: [
        _ListBlock(
          title: AppLocalizations.of(context).onboardingImplantsDevices,
          entries: [
            for (final i in data?.implants ?? const [])
              CardTile(
                title: i.name,
                subtitle: i.note,
                onTap: () => showImplantSheet(context, repo, i),
              ),
          ],
          addLabel: AppLocalizations.of(context).onboardingAddImplant,
          onAdd: () => showImplantSheet(context, repo),
        ),
        _ListBlock(
          title: AppLocalizations.of(context).medicalSurgeriesTitle,
          entries: [
            for (final s in data?.surgeries ?? const [])
              CardTile(
                title: s.name,
                subtitle: _details([s.year?.toString(), s.note]),
                onTap: () => showSurgerySheet(context, repo, s),
              ),
          ],
          addLabel: AppLocalizations.of(context).medicalAddSurgery,
          onAdd: () => showSurgerySheet(context, repo),
        ),
      ],
      primary: OnboardingLayout.continueButton(onTap: widget.nav.done),
    );
  }
}

class EmergencyContactsStep extends StatefulWidget {
  const EmergencyContactsStep({super.key, required this.nav});

  final StepNav nav;

  @override
  State<EmergencyContactsStep> createState() => _EmergencyContactsStepState();
}

class _EmergencyContactsStepState extends State<EmergencyContactsStep>
    with _CardLists {
  @override
  Widget build(BuildContext context) {
    final contacts = [...?data?.contacts]
      ..sort((a, b) => (b.isPrimary ? 1 : 0) - (a.isPrimary ? 1 : 0));
    return widget.nav.layout(
      context,
      name: AppLocalizations.of(context).onboardingMedicalSection,
      title: AppLocalizations.of(context).medicalContactsTitle,
      description: AppLocalizations.of(context).onboardingEmergencyDescription,
      children: [
        _ListBlock(
          title: AppLocalizations.of(context).onboardingContacts,
          entries: [
            for (final c in contacts)
              CardTile(
                title: c.name,
                subtitle: _details([c.relation, c.phone]),
                trailing: c.isPrimary ? Tag(AppLocalizations.of(context).medicalPrimary) : null,
                onTap: () => showContactSheet(context, repo, c),
              ),
          ],
          addLabel: AppLocalizations.of(context).medicalAddContact,
          onAdd: () => showContactSheet(context, repo),
        ),
        OnboardingInfo(
          title: AppLocalizations.of(context).onboardingShownOnCardTitle,
          text: AppLocalizations.of(context).onboardingShownOnCardText,
        ),
      ],
      primary: OnboardingLayout.continueButton(onTap: widget.nav.done),
    );
  }
}
