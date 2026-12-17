import 'package:flutter_test/flutter_test.dart';
import 'package:health_finder/features/onboarding/data/onboarding_progress.dart';

void main() {
  const steps = OnboardingStep.values;

  test('a new account starts at the first step', () {
    expect(OnboardingProgress.empty.next(resume: false), steps.first);
  });

  test(
    'after closing the app mid-way, the setup continues where it stopped',
    () {
      final progress = OnboardingProgress.empty
          .mark(OnboardingStep.permissions, StepStatus.done)
          .mark(OnboardingStep.personal, StepStatus.skipped);

      // Skipped steps are not shown again the first time through.
      expect(progress.next(resume: false), OnboardingStep.homeLocation);
    },
  );

  test('resumed from Home, skipped steps come back, done ones do not', () {
    final progress = OnboardingProgress.empty
        .mark(OnboardingStep.permissions, StepStatus.done)
        .mark(OnboardingStep.personal, StepStatus.skipped)
        .mark(OnboardingStep.homeLocation, StepStatus.done)
        .settle();

    expect(progress.next(resume: true), OnboardingStep.personal);
    expect(
      progress.next(after: OnboardingStep.personal, resume: true),
      OnboardingStep.medicalBasics,
    );
  });

  test('nothing left: no next step, and the setup is complete', () {
    var progress = OnboardingProgress.empty;
    for (final step in steps) {
      progress = progress.mark(step, StepStatus.done);
    }
    expect(progress.next(resume: true), isNull);
    expect(progress.isComplete, isTrue);
    expect(progress.remaining, isEmpty);
  });

  test('remaining counts skipped and unanswered steps', () {
    final progress = OnboardingProgress.empty
        .mark(OnboardingStep.permissions, StepStatus.done)
        .mark(OnboardingStep.personal, StepStatus.skipped);
    expect(progress.remaining, hasLength(steps.length - 1));
    expect(progress.remaining, contains(OnboardingStep.personal));
  });

  test('JSON round trip; unknown steps from other versions are ignored', () {
    final progress = OnboardingProgress.empty
        .mark(OnboardingStep.medicalBasics, StepStatus.skipped)
        .settle();
    final json = progress.toJson();
    final back = OnboardingProgress.fromJson({
      ...json,
      'steps': {...json['steps']! as Map, 'medications': 'done'},
    });

    expect(back.settled, isTrue);
    expect(back.statusOf(OnboardingStep.medicalBasics), StepStatus.skipped);
    expect(back.statuses, hasLength(1));
    expect(OnboardingProgress.fromJson('garbage').settled, isFalse);
  });

  test('parts of a section, for "Medical card 2/5"', () {
    expect(OnboardingStep.medicalDetails.partInSection, 2);
    expect(OnboardingStep.medicalDetails.partsInSection, 5);
  });

  test('the setup can be left only after the name step is done', () {
    expect(OnboardingStep.personal.required, isTrue);
    final skippedName = OnboardingProgress.empty.mark(
      OnboardingStep.permissions,
      StepStatus.done,
    );
    expect(skippedName.requiredDone, isFalse);
    expect(
      skippedName.mark(OnboardingStep.personal, StepStatus.done).requiredDone,
      isTrue,
    );
  });
}
