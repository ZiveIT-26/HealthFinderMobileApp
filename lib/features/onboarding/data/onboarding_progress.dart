import 'dart:convert';

import '../../../core/storage/app_preferences.dart';

/// Parts of the first-launch setup, shown as "STEP x OF n" and as the
/// segments of the progress bar.
enum OnboardingSection { account, aboutYou, medicalCard, preferences }

/// Screens of the setup after sign-in, in order. Every one can be skipped
/// and finished later, except the [required] ones: the name. Signing in
/// (the account section) happens on the login screen.
enum OnboardingStep {
  permissions(OnboardingSection.account),
  personal(OnboardingSection.aboutYou, required: true),
  homeLocation(OnboardingSection.aboutYou),
  medicalBasics(OnboardingSection.medicalCard),
  medicalDetails(OnboardingSection.medicalCard),
  healthHistory(OnboardingSection.medicalCard),
  implantsSurgeries(OnboardingSection.medicalCard),
  emergencyContacts(OnboardingSection.medicalCard),
  preferences(OnboardingSection.preferences);

  const OnboardingStep(this.section, {this.required = false});

  final OnboardingSection section;

  /// Cannot be skipped, and the setup cannot be left before it is done.
  final bool required;

  /// Position inside its section, e.g. medical card 2 of 5.
  int get partInSection =>
      values.where((s) => s.section == section && s.index <= index).length;

  int get partsInSection => values.where((s) => s.section == section).length;
}

enum StepStatus { done, skipped }

/// How far one account got with the setup on this device.
///
/// A step without a status was never answered; "skipped" ones are offered
/// again from Home until they are done.
class OnboardingProgress {
  const OnboardingProgress({this.statuses = const {}, this.settled = false});

  static const empty = OnboardingProgress();

  final Map<OnboardingStep, StepStatus> statuses;

  /// The user reached the end once or chose "Finish later": the app opens
  /// normally from now on, and the rest is offered from Home.
  final bool settled;

  StepStatus? statusOf(OnboardingStep step) => statuses[step];

  /// Steps that are not done yet (skipped or never answered).
  List<OnboardingStep> get remaining => OnboardingStep.values
      .where((s) => statuses[s] != StepStatus.done)
      .toList();

  bool get isComplete => remaining.isEmpty;

  /// The required steps are done: the user may leave the setup.
  bool get requiredDone => OnboardingStep.values
      .where((s) => s.required)
      .every((s) => statuses[s] == StepStatus.done);

  /// The first step to show, or null when there is nothing to show.
  ///
  /// The first time (and after the app was closed mid-way) the setup goes
  /// through the steps not answered yet. Opened again from Home ([resume]),
  /// it goes through the skipped ones as well.
  OnboardingStep? next({OnboardingStep? after, required bool resume}) {
    final start = after == null ? 0 : after.index + 1;
    for (final step in OnboardingStep.values.skip(start)) {
      final status = statuses[step];
      final open = resume ? status != StepStatus.done : status == null;
      if (open) return step;
    }
    return null;
  }

  OnboardingProgress mark(OnboardingStep step, StepStatus status) =>
      OnboardingProgress(
        statuses: {...statuses, step: status},
        settled: settled,
      );

  OnboardingProgress settle() =>
      OnboardingProgress(statuses: statuses, settled: true);

  Map<String, Object> toJson() => {
    'settled': settled,
    'steps': {for (final e in statuses.entries) e.key.name: e.value.name},
  };

  /// Unknown step names (from a newer or older app version) are ignored.
  static OnboardingProgress fromJson(Object? json) {
    if (json is! Map) return empty;
    final steps = json['steps'];
    final statuses = <OnboardingStep, StepStatus>{};
    if (steps is Map) {
      for (final e in steps.entries) {
        final step = OnboardingStep.values.asNameMap()[e.key];
        final status = StepStatus.values.asNameMap()[e.value];
        if (step != null && status != null) statuses[step] = status;
      }
    }
    return OnboardingProgress(
      statuses: statuses,
      settled: json['settled'] == true,
    );
  }
}

/// Reads and writes [OnboardingProgress] per account in [AppPreferences]
/// (`onboardingProgress`, a JSON object keyed by user id).
///
/// Device storage instead of the database: the router needs it before any
/// screen, and it holds no personal data, only which steps were answered.
class OnboardingStore {
  const OnboardingStore(this._preferences);

  final AppPreferences _preferences;

  OnboardingProgress of(String userId) =>
      OnboardingProgress.fromJson(_all()[userId]);

  Future<void> save(String userId, OnboardingProgress progress) =>
      _write({..._all(), userId: progress.toJson()});

  Future<void> mark(String userId, OnboardingStep step, StepStatus status) =>
      save(userId, of(userId).mark(step, status));

  Future<void> settle(String userId) => save(userId, of(userId).settle());

  /// "Delete my data": the account starts the setup from scratch.
  Future<void> forget(String userId) => _write({..._all()}..remove(userId));

  Map<String, Object?> _all() {
    final raw = _preferences.onboardingProgress;
    if (raw == null) return {};
    try {
      final decoded = jsonDecode(raw);
      return decoded is Map<String, Object?> ? decoded : {};
    } on FormatException {
      return {};
    }
  }

  Future<void> _write(Map<String, Object?> all) =>
      _preferences.setOnboardingProgress(jsonEncode(all));
}
