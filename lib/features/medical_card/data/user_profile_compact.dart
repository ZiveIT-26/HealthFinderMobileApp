import 'dart:ui' show Locale;

import '../../../l10n/app_localizations.dart';
import '../../profile/data/models/personal_info.dart';
import 'models/medical_card.dart';
import 'models/medical_card_data.dart';
import 'models/medical_records.dart';

/// Most characters of the whole profile. The backend has no limit since
/// `be97acb` (it documented 4000 before); this keeps the system message,
/// sent with every chat message, small.
const userProfileCompactMaxLength = 4000;

/// Most characters of the free-text notes that are sent.
const _notesMaxLength = 300;

/// The profile is English for the assistant, whatever the app language.
final _english = lookupAppLocalizations(const Locale('en'));

/// Short plain-text profile of the user, sent with every chat message as
/// `userProfileCompact` (backend docs/API.md). The backend puts it into the
/// chat as a system message, so the model can take conditions, allergies,
/// pregnancy or the insurer into account.
///
/// Only what helps the assistant is sent: no names, phone numbers, emergency
/// contacts, GP, home address or exact date of birth (the age is sent
/// instead). Empty fields are left out, so a sparse card costs few tokens.
/// Returns null when there is nothing to send.
///
/// Example:
/// ```text
/// 72 y, female, 165 cm, 70 kg, blood A+
/// Chronic conditions: type 2 diabetes (since 2015); hypertension
/// Allergies: penicillin (medication allergy: anaphylaxis); lactose (food intolerance)
/// Implants: pacemaker
/// Past surgeries: hip replacement (2019)
/// Needs step-free access
/// Insurer: Dôvera
/// ```
String? buildUserProfileCompact({
  required PersonalInfo info,
  required MedicalCardData medical,
  required DateTime today,
}) {
  final card = medical.card;
  final lines = <String>[
    ?_basics(info, card, today),
    if (card.isPregnantOn(today))
      'Pregnant, due ${_isoDate(card.pregnancyDueDate!)}',
    ?_list('Chronic conditions', medical.conditions.map(_condition)),
    ?_list('Allergies', medical.allergies.map(_allergy)),
    ?_list('Implants', medical.implants.map(_implant)),
    ?_list('Past surgeries', medical.surgeries.map(_surgery)),
    if (card.needsStepFreeAccess) 'Needs step-free access',
    if (_clean(card.insuranceName(_english)) case final insurer?)
      'Insurer: $insurer',
    if (_clean(card.notes) case final notes?)
      'Notes: ${_truncate(notes, _notesMaxLength)}',
  ];
  if (lines.isEmpty) return null;
  return _truncate(lines.join('\n'), userProfileCompactMaxLength);
}

/// "2027-03-10": unambiguous for the assistant, unlike the app's localized
/// `formatDate`.
String _isoDate(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';

/// "72 y, female, 165 cm, 70 kg, blood A+".
String? _basics(PersonalInfo info, MedicalCard card, DateTime today) {
  final birth = info.dateOfBirth;
  final parts = [
    if (birth != null) '${_age(birth, today)} y',
    if (info.sex case final sex?) sex == Sex.other ? 'sex: other' : sex.name,
    if (info.heightCm case final height?) '$height cm',
    if (info.weightKg case final weight?) '${_number(weight)} kg',
    if (card.bloodType case final blood?) 'blood ${blood.label}',
  ];
  return parts.isEmpty ? null : parts.join(', ');
}

String? _list(String label, Iterable<String?> items) {
  final present = items.whereType<String>().toList();
  return present.isEmpty ? null : '$label: ${present.join('; ')}';
}

String? _condition(ChronicCondition c) => _item(c.name, [
      if (c.since case final since?) 'since $since',
      ?_clean(c.note),
    ]);

/// "penicillin (medication allergy: anaphylaxis)".
String? _allergy(Allergy a) {
  final type = switch (a.category) {
    AllergyCategory.other => a.kind.name,
    final category => '${category.name} ${a.kind.name}',
  };
  final reaction = _clean(a.reaction);
  return _item(a.name, [reaction == null ? type : '$type: $reaction']);
}

String? _implant(Implant i) => _item(i.name, [?_clean(i.note)]);

String? _surgery(Surgery s) => _item(s.name, [
      if (s.year case final year?) '$year',
      ?_clean(s.note),
    ]);

/// "name (detail, detail)", or null without a name.
String? _item(String name, List<String> details) {
  final cleanName = _clean(name);
  if (cleanName == null) return null;
  return details.isEmpty ? cleanName : '$cleanName (${details.join(', ')})';
}

/// User text on one line, without extra spaces; null when empty.
String? _clean(String? text) {
  final value = text?.replaceAll(RegExp(r'\s+'), ' ').trim();
  return value == null || value.isEmpty ? null : value;
}

String _truncate(String text, int max) =>
    text.length <= max ? text : '${text.substring(0, max - 1)}…';

int _age(DateTime birth, DateTime today) {
  var age = today.year - birth.year;
  final hadBirthday = today.month > birth.month ||
      (today.month == birth.month && today.day >= birth.day);
  if (!hadBirthday) age--;
  return age;
}

/// "70" instead of "70.0", "70.5" stays.
String _number(double value) => value == value.roundToDouble()
    ? value.toInt().toString()
    : value.toStringAsFixed(1);
