import 'package:flutter/services.dart';

import 'package:material_ui/material_ui.dart';

import '../../../../core/data/repositories.dart';
import '../../../../core/formatting/dates.dart';
import '../../../../core/theme/theme.dart';
import '../../../profile/data/models/personal_info.dart';
import '../../../profile/presentation/widgets/home_location_picker.dart';
import '../onboarding_screen.dart';
import '../widgets/onboarding_controls.dart';
import '../widgets/onboarding_layout.dart';
import '../../../../l10n/app_localizations.dart';

class PersonalStep extends StatefulWidget {
  const PersonalStep({super.key, required this.nav});

  final StepNav nav;

  @override
  State<PersonalStep> createState() => _PersonalStepState();
}

class _PersonalStepState extends State<PersonalStep> {
  final _name = TextEditingController();
  final _height = TextEditingController();
  final _weight = TextEditingController();

  PersonalInfo? _info;
  String? _googleName;
  DateTime? _birth;
  Sex? _sex;
  bool _busy = false;

  bool _loading = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loading) return;
    _loading = true;
    _load(RepositoriesScope.of(context));
  }

  Future<void> _load(Repositories repositories) async {
    final info = await repositories.personalInfo.get();
    final profile = await repositories.profile.get();
    if (!mounted) return;
    setState(() {
      _info = info;
      _googleName = profile?.displayName;
      _name.text = info.displayName ?? profile?.displayName ?? '';
      _birth = info.dateOfBirth;
      _sex = info.sex;
      _height.text = info.heightCm?.toString() ?? '';
      _weight.text = info.weightKg == null ? '' : _number(info.weightKg!);
    });
  }

  @override
  void dispose() {
    _name.dispose();
    _height.dispose();
    _weight.dispose();
    super.dispose();
  }

  Future<void> _pickBirth() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _birth ?? DateTime(now.year - 30, now.month, now.day),
      firstDate: DateTime(1900),
      lastDate: now,
      // A birthday is found faster by year first.
      initialDatePickerMode: DatePickerMode.year,
      helpText: AppLocalizations.of(context).personalDateOfBirth,
    );
    if (picked != null) setState(() => _birth = picked);
  }

  Future<void> _continue() async {
    final info = _info;
    if (info == null) return;
    setState(() => _busy = true);
    final name = _name.text.trim();
    final repo = RepositoriesScope.of(context).personalInfo;
    final saved = await trySave(
      context,
      () => repo.save(
        info.copyWith(
          // The Google name is used when nothing else is set.
          displayName: name.isEmpty || name == _googleName ? null : name,
          dateOfBirth: _birth,
          sex: _sex,
          heightCm: int.tryParse(_height.text.trim()),
          weightKg: double.tryParse(
            _weight.text.trim().replaceAll(',', AppLocalizations.of(context).authLoginConsentEnd),
          ),
        ),
      ),
    );
    if (!saved) {
      if (mounted) setState(() => _busy = false);
      return;
    }
    await widget.nav.done();
  }

  @override
  void initState() {
    super.initState();
    // "Continue" follows whether a name is typed.
    _name.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final birth = _birth;
    final hasName = _name.text.trim().isNotEmpty;
    return widget.nav.layout(
      context,
      requirementMet: hasName,
      name: AppLocalizations.of(context).onboardingAboutYouSection,
      title: AppLocalizations.of(context).onboardingAboutYouTitle,
      description: AppLocalizations.of(context).onboardingAboutYouDescription,
      children: [
        OnboardingField(
          label: AppLocalizations.of(context).onboardingNameRequired,
          controller: _name,
          hint: AppLocalizations.of(context).onboardingNameHint,
          textCapitalization: TextCapitalization.words,
          helper: _googleName == null ? null : AppLocalizations.of(context).personalNameHelper,
        ),
        OnboardingPickerField(
          label: AppLocalizations.of(context).onboardingDateOfBirthOptional,
          value: birth == null ? null : formatDate(birth, AppLocalizations.of(context).localeName),
          placeholder: AppLocalizations.of(context).personalDatePlaceholder,
          icon: Icons.calendar_today_outlined,
          onTap: _pickBirth,
        ),
        OnboardingChoices<Sex>(
          label: AppLocalizations.of(context).onboardingSexOptional,
          options: [
            (Sex.female, AppLocalizations.of(context).personalSexFemale),
            (Sex.male, AppLocalizations.of(context).personalSexMale),
            (Sex.other, AppLocalizations.of(context).personalSexOther),
          ],
          value: _sex,
          onChanged: (v) => setState(() => _sex = v),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
          children: [
            Expanded(
              child: OnboardingField(
                label: AppLocalizations.of(context).onboardingHeightOptional,
                controller: _height,
                suffix: 'cm',
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(3),
                ],
              ),
            ),
            Expanded(
              child: OnboardingField(
                label: AppLocalizations.of(context).onboardingWeightOptional,
                controller: _weight,
                suffix: 'kg',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(r'^\d{0,3}([.,]\d?)?'),
                  ),
                ],
              ),
            ),
          ],
        ),
        OnboardingInfo(
          title: AppLocalizations.of(context).onboardingShareComfortableTitle,
          text: AppLocalizations.of(context).onboardingShareComfortableText,
        ),
      ],
      // The name is required: without it the step cannot be left.
      primary: OnboardingLayout.continueButton(
        onTap: _busy || _info == null || !hasName ? null : _continue,
      ),
    );
  }

  static String _number(double value) => value == value.roundToDouble()
      ? value.toInt().toString()
      : value.toString();
}

class HomeLocationStep extends StatefulWidget {
  const HomeLocationStep({super.key, required this.nav});

  final StepNav nav;

  @override
  State<HomeLocationStep> createState() => _HomeLocationStepState();
}

class _HomeLocationStepState extends State<HomeLocationStep> {
  PersonalInfo? _info;
  HomeLocationDraft? _draft;
  bool _loading = false;
  bool _busy = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loading) return;
    _loading = true;
    RepositoriesScope.of(context).personalInfo.get().then((info) {
      if (mounted) setState(() => _info = info);
    });
  }

  Future<void> _continue() async {
    final info = _info;
    final home = _draft?.toLocation() ?? info?.fallbackLocation;
    if (info == null || home == null) return;
    setState(() => _busy = true);
    final repo = RepositoriesScope.of(context).personalInfo;
    if (!await trySave(
      context,
      () => repo.save(info.copyWith(fallbackLocation: home)),
    )) {
      if (mounted) setState(() => _busy = false);
      return;
    }
    await widget.nav.done();
  }

  @override
  Widget build(BuildContext context) {
    final info = _info;
    return widget.nav.layout(
      context,
      name: AppLocalizations.of(context).onboardingHomeSection,
      title: AppLocalizations.of(context).onboardingHomeTitle,
      description: AppLocalizations.of(context).onboardingHomeDescription,
      children: [
        if (info == null)
          const SizedBox(
            height: 280,
            child: Center(
              child: CircularProgressIndicator(color: AppColors.colorBrand),
            ),
          )
        else
          HomeLocationPicker(
            initial: info.fallbackLocation,
            mapHeight: 280,
            onChanged: (draft) => setState(() => _draft = draft),
          ),
      ],
      primary: OnboardingLayout.continueButton(
        label: AppLocalizations.of(context).homeLocationSave,
        onTap: _busy || info == null || (_draft?.resolving ?? false)
            ? null
            : _continue,
      ),
    );
  }
}
