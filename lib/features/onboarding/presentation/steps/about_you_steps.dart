import 'package:flutter/services.dart';

import '../../../../l10n/l10n.dart';

import 'package:material_ui/material_ui.dart';

import '../../../../core/data/repositories.dart';
import '../../../../core/formatting/dates.dart';
import '../../../../core/theme/theme.dart';
import '../../../profile/data/models/personal_info.dart';
import '../../../profile/presentation/widgets/home_location_picker.dart';
import '../onboarding_screen.dart';
import '../widgets/onboarding_controls.dart';
import '../widgets/onboarding_layout.dart';

/// Figma "03 · Personal details": the name from Google (editable), and
/// optional date of birth, sex, height and weight.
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
      helpText: context.l10n.dateOfBirth,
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
            _weight.text.trim().replaceAll(',', context.l10n.consentEnd),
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
      name: context.l10n.aboutYouSection,
      title: context.l10n.aboutYouTitle,
      description: context.l10n.aboutYouDescription,
      children: [
        OnboardingField(
          label: context.l10n.nameRequired,
          controller: _name,
          hint: context.l10n.nameHint,
          textCapitalization: TextCapitalization.words,
          helper: _googleName == null ? null : context.l10n.nameFromGoogle,
        ),
        OnboardingPickerField(
          label: context.l10n.dateOfBirthOptional,
          value: birth == null ? null : formatDate(birth),
          placeholder: context.l10n.dateHint,
          icon: Icons.calendar_today_outlined,
          onTap: _pickBirth,
        ),
        OnboardingChoices<Sex>(
          label: context.l10n.sexOptional,
          options: [
            (Sex.female, context.l10n.female),
            (Sex.male, context.l10n.male),
            (Sex.other, context.l10n.other),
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
                label: context.l10n.heightOptional,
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
                label: context.l10n.weightOptional,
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
          title: context.l10n.shareComfortableTitle,
          text: context.l10n.shareComfortableText,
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

/// Figma "03b · Home location": optional; the map is right in the step.
/// "Continue" saves the point under the pin as the home address.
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
      name: context.l10n.homeSection,
      title: context.l10n.homeTitle,
      description: context.l10n.homeDescription,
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
        label: context.l10n.saveHomeAddress,
        onTap: _busy || info == null || (_draft?.resolving ?? false)
            ? null
            : _continue,
      ),
    );
  }
}
