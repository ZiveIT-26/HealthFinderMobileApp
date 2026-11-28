import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';

import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/gradient_surface.dart';
import '../../data/onboarding_progress.dart';
import '../widgets/onboarding_layout.dart';

/// Figma "09 · Ready to begin": the setup is done. "Your setup" lists each
/// part with its state; tapping one opens it again to change answers, then
/// comes back here.
class ReadyStep extends StatelessWidget {
  const ReadyStep({
    super.key,
    required this.progress,
    required this.onOpen,
    required this.onReview,
  });

  final OnboardingProgress progress;
  final Future<void> Function() onOpen;
  final ValueChanged<OnboardingSection> onReview;

  String _status(
    BuildContext context,
    OnboardingSection section, {
    required String done,
  }) {
    final steps = OnboardingStep.values.where((s) => s.section == section);
    final finished = steps
        .where((s) => progress.statusOf(s) == StepStatus.done)
        .length;
    if (finished == steps.length) return done;
    if (finished == 0) return context.l10n.skippedTapToAdd;
    return context.l10n.partsDone(finished, steps.length);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'HealthFinder',
                      style: AppTextStyles.title.copyWith(fontSize: 21),
                    ),
                  ),
                  Text(
                    context.l10n.readyKicker,
                    style: AppTextStyles.label.copyWith(
                      color: AppColors.colorPressed,
                      fontSize: 13,
                      letterSpacing: 0.4,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 22, 24, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const _CompleteCard(),
                    const SizedBox(height: 24),
                    Text(context.l10n.yourSetup, style: AppTextStyles.title),
                    const SizedBox(height: 12),
                    _SetupRow(
                      context.l10n.account,
                      context.l10n.profileCreated,
                    ),
                    _SetupRow(
                      context.l10n.aboutYou,
                      _status(
                        context,
                        OnboardingSection.aboutYou,
                        done: context.l10n.doneEditAnytime,
                      ),
                      onTap: () => onReview(OnboardingSection.aboutYou),
                    ),
                    _SetupRow(
                      context.l10n.healthProfile,
                      _status(
                        context,
                        OnboardingSection.medicalCard,
                        done: context.l10n.optionalEditAnytime,
                      ),
                      onTap: () => onReview(OnboardingSection.medicalCard),
                    ),
                    // Comes with the medications epic.
                    _SetupRow(
                      context.l10n.medications,
                      context.l10n.addMedicinesAnytime,
                    ),
                    _SetupRow(
                      context.l10n.reminders,
                      _status(
                        context,
                        OnboardingSection.preferences,
                        done: context.l10n.readyWhenEnabled,
                      ),
                      onTap: () => onReview(OnboardingSection.preferences),
                    ),
                    _SetupRow(
                      context.l10n.permissions,
                      _status(
                        context,
                        OnboardingSection.account,
                        done: context.l10n.done,
                      ),
                      onTap: () => onReview(OnboardingSection.account),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      context.l10n.tapPartToChange,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body.copyWith(
                        fontSize: 15,
                        color: AppColors.ink,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 8,
                children: [
                  AppButton.text(
                    context.l10n.openApp,
                    size: AppButtonSize.large,
                    expanded: true,
                    onTap: onOpen,
                  ),
                  OnboardingLayout.note(context.l10n.revisitSettings),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "SETUP COMPLETE" card with the mascot (Figma "Welcome complete").
class _CompleteCard extends StatelessWidget {
  const _CompleteCard();

  @override
  Widget build(BuildContext context) {
    return GradientSurface(
      background: AppGradients.ai,
      padding: const EdgeInsets.fromLTRB(18, 16, 10, 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.setupComplete,
                  style: AppTextStyles.label.copyWith(
                    color: AppColors.colorPressed,
                    fontSize: 13,
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  context.l10n.allSet,
                  style: AppTextStyles.heroName.copyWith(fontSize: 28),
                ),
                const SizedBox(height: 10),
                Text(
                  context.l10n.profileReady,
                  style: AppTextStyles.body.copyWith(
                    fontSize: 15,
                    color: OnboardingColors.mutedText,
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  context.l10n.oneStepAtATime,
                  style: AppTextStyles.body.copyWith(
                    fontSize: 14.5,
                    color: AppColors.ink,
                  ),
                ),
              ],
            ),
          ),
          Image.asset(
            'assets/illustrations/ai_assistant.png',
            width: 120,
            excludeFromSemantics: true,
          ),
        ],
      ),
    );
  }
}

/// One row of "Your setup": soft purple, label left, state right. With
/// [onTap] it opens that part again.
class _SetupRow extends StatelessWidget {
  const _SetupRow(this.label, this.value, {this.onTap});

  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: AppColors.colorSoft,
        borderRadius: BorderRadius.circular(AppRadius.field),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.field),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 52),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: Text(
                      label,
                      style: AppTextStyles.label.copyWith(fontSize: 15.5),
                    ),
                  ),
                  Text(
                    value,
                    style: AppTextStyles.body.copyWith(
                      fontSize: 14.5,
                      color: AppColors.ink,
                    ),
                  ),
                  if (onTap != null)
                    const Icon(
                      Icons.chevron_right,
                      size: 20,
                      color: AppColors.colorPressed,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
