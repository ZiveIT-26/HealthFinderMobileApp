import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../../core/data/repositories.dart';
import '../../../../core/formatting/dates.dart';
import '../../../../core/mode/mode_variant.dart';
import '../../../../core/theme/granny_theme.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/detail_page.dart';
import '../../../../core/widgets/card_tile.dart';
import '../../../../core/widgets/draft_form.dart';
import '../../../../core/widgets/form_fields.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../core/widgets/inline_text_field.dart';
import '../../../../core/widgets/section_list.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../core/widgets/tag.dart';
import '../../../profile/data/models/personal_info.dart';
import '../../../profile/presentation/widgets/settings_controls.dart';
import '../../data/models/medical_card.dart';
import '../../data/models/medical_card_data.dart';
import '../../data/models/medical_records.dart';
import '../widgets/medical_entry_sheets.dart';
import '../widgets/medical_list_section.dart';

const _storageNote = 'Information is stored locally on this device and is not '
    'shared automatically with clinicians or emergency services.';

/// Medical card. Every entry is self-reported and shown as is, never
/// assessed.
///
/// The single values are edited in place and kept in a draft; "Save" in the
/// header appears when the draft differs from the stored card and writes it
/// in one go. The lists are shown one row per item.
class MedicalCardScreen extends StatefulWidget {
  const MedicalCardScreen({super.key});

  @override
  State<MedicalCardScreen> createState() => _MedicalCardScreenState();
}

class _MedicalCardScreenState extends State<MedicalCardScreen>
    with DraftForm<MedicalCardScreen, MedicalCard> {
  Repositories? _repositories;
  StreamSubscription<MedicalCardData>? _cardSubscription;
  StreamSubscription<PersonalInfo>? _personalSubscription;

  MedicalCardData? _data;

  /// For the sex: pregnancy is shown only for women.
  PersonalInfo _personal = PersonalInfo.empty;

  final _insurerName = TextEditingController();
  final _gpName = TextEditingController();
  final _gpPhone = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_repositories != null) return;
    final repositories = _repositories = RepositoriesScope.of(context);
    if (!repositories.currentUser.isSignedIn) return;
    _cardSubscription = repositories.medicalCard.watch().listen(_onCard);
    _personalSubscription = repositories.personalInfo
        .watch()
        .listen((info) => setState(() => _personal = info));
  }

  @override
  void dispose() {
    _cardSubscription?.cancel();
    _personalSubscription?.cancel();
    _insurerName.dispose();
    _gpName.dispose();
    _gpPhone.dispose();
    super.dispose();
  }

  void _onCard(MedicalCardData data) {
    _data = data;
    receiveStored(data.card);
  }

  @override
  void onDraftReset(MedicalCard card) {
    _insurerName.text = card.insuranceCompanyOther ?? '';
    _gpName.text = card.gpName ?? '';
    _gpPhone.text = card.gpPhone ?? '';
  }

  @override
  Future<void> writeDraft(MedicalCard draft) =>
      _repositories!.medicalCard.saveCard(draft);

  @override
  Widget build(BuildContext context) {
    final data = _data;
    return DetailPage(
      title: 'Medical Card',
      realTextSize: true,
      action: saveButton,
      body: SectionList(
        children: [
          if (data != null)
            ..._sections(data, draft!)
          else if (_cardSubscription == null)
            Text(
              'Sign in to see your medical card.',
              style: context.isGrannyMode ? GrannyTextStyles.body : AppTextStyles.body,
            ),
          Text(
            _storageNote,
            style: context.isGrannyMode ? GrannyTextStyles.meta : AppTextStyles.caption,
          ),
        ],
      ),
    );
  }

  /// Current medications are not shown yet: they come from the medications
  /// table, which is designed later.
  List<Widget> _sections(MedicalCardData data, MedicalCard card) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dueDate = card.pregnancyDueDate;

    return [
      const SectionTitle('Medical information'),
      // Labeled fields, as on Personal Information; the switch stays a row.
      _fields([
        LabeledField(
          label: 'Blood type',
          child: PickerField(
            value: card.bloodType?.label,
            onTap: () => _pickBloodType(card.bloodType),
            onClear: () => edit((c) => c.copyWith(bloodType: null)),
          ),
        ),
        // Only for women. A passed due date is kept but not shown.
        if (_personal.sex == Sex.female)
          LabeledField(
            label: 'Pregnancy due date',
            child: PickerField(
              value: dueDate != null && card.isPregnantOn(today)
                  ? formatDate(dueDate)
                  : null,
              placeholder: 'DD / MM / YYYY',
              icon: Icons.calendar_today_outlined,
              onTap: () => _pickDueDate(today),
              onClear: () => edit((c) => c.copyWith(pregnancyDueDate: null)),
            ),
          ),
        GroupedCard(children: [
          SettingsSwitchTile(
            title: 'Step-free access',
            value: card.needsStepFreeAccess,
            onChanged: (value) =>
                edit((c) => c.copyWith(needsStepFreeAccess: value)),
          ),
        ]),
      ]),
      ..._lists(data),
      const SectionTitle('Insurance & GP'),
      _fields([
        LabeledField(
          label: 'Health insurance',
          child: ChoiceGroup<InsuranceCompany>(
            options: [
              for (final company in InsuranceCompany.values)
                (company, company.label),
            ],
            value: card.insuranceCompany,
            onChanged: (value) {
              // The model drops the insurer name for any other choice.
              if (value != InsuranceCompany.other) _insurerName.clear();
              edit((c) => c.copyWith(insuranceCompany: value));
            },
          ),
        ),
        if (card.insuranceCompany == InsuranceCompany.other)
          LabeledField(
            label: 'Insurer name',
            child: InlineTextField(
              controller: _insurerName,
              textAlign: TextAlign.left,
              onChanged: (value) =>
                  edit((c) => c.copyWith(insuranceCompanyOther: value)),
            ),
          ),
        _gpFields(),
      ]),
    ];
  }

  /// Doctor and phone side by side; one under the other in granny mode,
  /// where two large fields don't fit in a row.
  Widget _gpFields() {
    final name = LabeledField(
      label: 'Personal doctor',
      child: InlineTextField(
        controller: _gpName,
        textAlign: TextAlign.left,
        onChanged: (value) => edit((c) => c.copyWith(gpName: value)),
      ),
    );
    final phone = LabeledField(
      label: "Doctor's phone",
      child: InlineTextField.phone(
        controller: _gpPhone,
        textAlign: TextAlign.left,
        onChanged: (value) => edit((c) => c.copyWith(gpPhone: value)),
      ),
    );
    if (context.isGrannyMode) return _fields([name, phone]);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.l,
      children: [Expanded(child: name), Expanded(child: phone)],
    );
  }

  /// Fields of one section, with the same gap as on Personal Information.
  static Widget _fields(List<Widget> children) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.l,
        children: children,
      );

  Future<void> _pickBloodType(BloodType? current) async {
    final picked = await showOptionsSheet<BloodType?>(
      context: context,
      title: 'Blood type',
      options: [
        const SheetOption(null, 'Not set'),
        for (final type in BloodType.values) SheetOption(type, type.label),
      ],
      selected: current,
    );
    if (picked != null && mounted) {
      edit((c) => c.copyWith(bloodType: picked.value));
    }
  }

  Future<void> _pickDueDate(DateTime today) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: today,
      firstDate: today,
      lastDate: today.add(const Duration(days: 300)),
    );
    if (picked != null && mounted) {
      edit((c) => c.copyWith(pregnancyDueDate: picked));
    }
  }

  /// The lists, a row per entry; tapping an entry or "Add" opens its
  /// sheet (`medical_entry_sheets.dart`), which saves by itself.
  List<Widget> _lists(MedicalCardData data) {
    final repo = _repositories!.medicalCard;
    return [
      MedicalListSection(
        title: 'Allergies & intolerances',
        addLabel: 'Add allergy or intolerance',
        onAdd: () => showAllergySheet(context, repo),
        items: [
          for (final a in data.allergies)
            CardTile(
              title: a.name,
              subtitle: _details([a.category.label, a.reaction]),
              trailing: Tag(a.kind.label),
              opensDetails: true,
              onTap: () => showAllergySheet(context, repo, a),
            ),
        ],
      ),
      MedicalListSection(
        title: 'Chronic conditions',
        addLabel: 'Add condition',
        onAdd: () => showConditionSheet(context, repo),
        items: [
          for (final c in data.conditions)
            CardTile(
              title: c.name,
              subtitle: _details([if (c.since != null) 'Since ${c.since}', c.note]),
              opensDetails: true,
              onTap: () => showConditionSheet(context, repo, c),
            ),
        ],
      ),
      MedicalListSection(
        title: 'Implants & devices',
        addLabel: 'Add implant or device',
        onAdd: () => showImplantSheet(context, repo),
        items: [
          for (final i in data.implants)
            CardTile(
              title: i.name,
              subtitle: i.note,
              opensDetails: true,
              onTap: () => showImplantSheet(context, repo, i),
            ),
        ],
      ),
      MedicalListSection(
        title: 'Past surgeries',
        addLabel: 'Add surgery',
        onAdd: () => showSurgerySheet(context, repo),
        items: [
          for (final s in data.surgeries)
            CardTile(
              title: s.name,
              subtitle: _details([s.year?.toString(), s.note]),
              opensDetails: true,
              onTap: () => showSurgerySheet(context, repo, s),
            ),
        ],
      ),
      MedicalListSection(
        title: 'Emergency contacts',
        addLabel: 'Add contact',
        onAdd: () => showContactSheet(context, repo),
        items: [
          for (final c in _primaryFirst(data.contacts))
            CardTile(
              title: c.name,
              subtitle: _details([c.relation, c.phone]),
              trailing: c.isPrimary ? const Tag('Primary') : null,
              opensDetails: true,
              onTap: () => showContactSheet(context, repo, c),
            ),
        ],
      ),
    ];
  }

  /// "Food · Rash"; null when every part is empty.
  static String? _details(List<String?> parts) {
    final text = parts.whereType<String>().where((p) => p.isNotEmpty).join(' · ');
    return text.isEmpty ? null : text;
  }

  static List<EmergencyContact> _primaryFirst(List<EmergencyContact> contacts) =>
      [...contacts.where((c) => c.isPrimary), ...contacts.where((c) => !c.isPrimary)];
}

extension on AllergyKind {
  String get label => switch (this) {
        AllergyKind.allergy => 'Allergy',
        AllergyKind.intolerance => 'Intolerance',
      };
}

extension on AllergyCategory {
  String get label => switch (this) {
        AllergyCategory.medication => 'Medication',
        AllergyCategory.food => 'Food',
        AllergyCategory.other => 'Other',
      };
}
