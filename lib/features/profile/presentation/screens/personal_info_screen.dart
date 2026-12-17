import 'dart:async';

import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/data/repositories.dart';
import '../../../../core/formatting/dates.dart';
import '../../../../core/formatting/masking.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/detail_page.dart';
import '../../../../core/widgets/draft_form.dart';
import '../../../../core/widgets/form_fields.dart';
import '../../../../core/widgets/inline_text_field.dart';
import '../../../../core/widgets/section_list.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/personal_info.dart';
import '../../data/models/profile.dart';

/// Personal Information from `personal_info`, edited in place like the
/// medical card: "Save" in the header writes all changes at once.
///
/// The display name replaces the Google name in the app only. The email is
/// the account's and shown masked. The home location opens the map
/// (`HomeLocationScreen`), which saves it by itself.
class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen>
    with DraftForm<PersonalInfoScreen, PersonalInfo> {
  Repositories? _repositories;
  StreamSubscription<PersonalInfo>? _subscription;
  StreamSubscription<Profile?>? _profileSubscription;

  /// Account from Google: the email and the default name.
  Profile? _profile;

  final _displayName = TextEditingController();
  final _height = TextEditingController();
  final _weight = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_repositories != null) return;
    final repositories = _repositories = RepositoriesScope.of(context);
    if (!repositories.currentUser.isSignedIn) return;
    _subscription = repositories.personalInfo.watch().listen(receiveStored);
    _profileSubscription = repositories.profile
        .watch()
        .listen((profile) => setState(() => _profile = profile));
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _profileSubscription?.cancel();
    _displayName.dispose();
    _height.dispose();
    _weight.dispose();
    super.dispose();
  }

  @override
  void onDraftReset(PersonalInfo info) {
    _displayName.text = info.displayName ?? '';
    _height.text = info.heightCm?.toString() ?? '';
    _weight.text = info.weightKg == null ? '' : _number(info.weightKg!);
  }

  @override
  Future<void> writeDraft(PersonalInfo draft) =>
      _repositories!.personalInfo.save(draft);

  @override
  Widget build(BuildContext context) {
    final info = draft;
    final l10n = AppLocalizations.of(context);
    return DetailPage(
      title: l10n.personalTitle,
      realTextSize: true,
      action: saveButton,
      body: SectionList(
        children: [
          if (info != null) _form(info),
        ],
      ),
    );
  }

  /// Labeled outlined fields, as in the onboarding "A little about you".
  Widget _form(PersonalInfo info) {
    final l10n = AppLocalizations.of(context);
    final email = _profile?.email;
    final dateOfBirth = info.dateOfBirth;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.l,
      children: [
        LabeledField(
          label: l10n.personalName,
          helper: l10n.personalNameHelper,
          child: InlineTextField(
            controller: _displayName,
            textAlign: TextAlign.left,
            // Empty: the Google name is used.
            hint: _profile?.displayName ?? l10n.commonNotSet,
            onChanged: (value) => edit((i) => i.copyWith(displayName: value)),
          ),
        ),
        LabeledField(
          label: l10n.commonEmail,
          child: PickerField(
            value: email == null ? null : maskEmail(email),
            icon: null,
            onTap: null,
          ),
        ),
        LabeledField(
          label: l10n.personalDateOfBirth,
          child: PickerField(
            value: dateOfBirth == null ? null : formatDate(dateOfBirth, l10n.localeName),
            placeholder: l10n.personalDatePlaceholder,
            icon: Icons.calendar_today_outlined,
            onTap: () => _pickDateOfBirth(dateOfBirth),
            onClear: () => edit((i) => i.copyWith(dateOfBirth: null)),
          ),
        ),
        LabeledField(
          label: l10n.personalSex,
          child: ChoiceGroup<Sex>(
            options: [for (final sex in Sex.values) (sex, sex.label(l10n))],
            value: info.sex,
            onChanged: (value) => edit((i) => i.copyWith(sex: value)),
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.l,
          children: [
            Expanded(
              child: LabeledField(
                label: l10n.personalHeight,
                child: InlineTextField(
                  controller: _height,
                  textAlign: TextAlign.left,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(3),
                  ],
                  suffix: l10n.personalHeightUnit,
                  onChanged: (value) => edit(
                    (i) => i.copyWith(heightCm: value == null ? null : int.parse(value)),
                  ),
                ),
              ),
            ),
            Expanded(
              child: LabeledField(
                label: l10n.personalWeight,
                child: InlineTextField(
                  controller: _weight,
                  textAlign: TextAlign.left,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    // Up to 3 digits, then one decimal; comma or dot.
                    FilteringTextInputFormatter.allow(RegExp(r'^\d{0,3}([.,]\d?)?')),
                  ],
                  suffix: l10n.personalWeightUnit,
                  onChanged: (value) => edit(
                    (i) => i.copyWith(weightKg: _parseWeight(value)),
                  ),
                ),
              ),
            ),
          ],
        ),
        LabeledField(
          label: l10n.personalHomeLocation,
          helper: l10n.personalHomeLocationHelper,
          child: PickerField(
            value: info.fallbackLocation?.label,
            placeholder: l10n.personalSetOnMap,
            icon: Icons.chevron_right,
            onTap: _editHomeLocation,
          ),
        ),
      ],
    );
  }

  Future<void> _pickDateOfBirth(DateTime? current) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: current ?? DateTime(today.year - 30, today.month, today.day),
      firstDate: DateTime(1900),
      lastDate: today,
    );
    if (picked != null && mounted) {
      edit((i) => i.copyWith(dateOfBirth: picked));
    }
  }

  /// The map screen saves the home location by itself. Unsaved changes on
  /// this page then get the new value too, so their "Save" keeps it.
  Future<void> _editHomeLocation() async {
    await context.push(AppRoutes.homeLocation);
    if (!mounted) return;
    final stored = await _repositories!.personalInfo.get();
    if (!mounted || draft == null) return;
    edit((i) => i.copyWith(fallbackLocation: stored.fallbackLocation));
  }

  /// "72,5" -> 72.5. Null for empty or a lone separator.
  static double? _parseWeight(String? value) =>
      value == null ? null : double.tryParse(value.replaceAll(',', '.'));

  /// "72" instead of "72.0".
  static String _number(double value) =>
      value == value.roundToDouble() ? value.toInt().toString() : value.toString();
}

extension on Sex {
  String label(AppLocalizations l10n) => switch (this) {
        Sex.female => l10n.personalSexFemale,
        Sex.male => l10n.personalSexMale,
        Sex.other => l10n.personalSexOther,
      };
}
