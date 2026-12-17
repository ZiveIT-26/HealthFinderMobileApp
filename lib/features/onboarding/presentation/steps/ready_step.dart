import 'package:material_ui/material_ui.dart';

import '../../../../core/data/repositories.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/gradient_surface.dart';
import '../../data/onboarding_progress.dart';
import '../widgets/onboarding_layout.dart';
import '../../../../l10n/app_localizations.dart';

/// "Ready to begin": the setup is done. "Your setup" lists the sections in
/// the order the user went through them, each with one segment per part
/// (done or not) and the parts still open. Tapping a section opens it again,
/// then comes back here.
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final profile = RepositoriesScope.of(context).profile.get();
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
                    l10n.onboardingReadyKicker,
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
                    Text(l10n.onboardingYourSetup, style: AppTextStyles.title),
                    const SizedBox(height: 12),
                    // In the order the user went through them.
                    FutureBuilder(
                      future: profile,
                      builder: (context, snapshot) => _SetupRow(
                        title: l10n.settingsSectionAccount,
                        status: '✓ ${l10n.onboardingSignedIn}',
                        statusColor: AppColors.colorPressed,
                        note: snapshot.data?.email,
                      ),
                    ),
                    _section(
                      context,
                      OnboardingSection.account,
                      l10n.onboardingPermissions,
                    ),
                    _section(
                      context,
                      OnboardingSection.aboutYou,
                      l10n.onboardingAboutYou,
                    ),
                    _section(
                      context,
                      OnboardingSection.medicalCard,
                      l10n.onboardingMedicalCardTitle,
                    ),
                    // Comes with the medications epic.
                    _SetupRow(
                      title: l10n.onboardingMedications,
                      status: l10n.onboardingComesLater,
                      statusColor: OnboardingColors.mutedText,
                      disabled: true,
                    ),
                    _section(
                      context,
                      OnboardingSection.preferences,
                      l10n.onboardingRemindersPrivacy,
                    ),
                    const SizedBox(height: 4),
                    _Legend(done: l10n.onboardingDone, skipped: l10n.onboardingLegendSkipped),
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
                    l10n.onboardingOpenApp,
                    size: AppButtonSize.large,
                    expanded: true,
                    onTap: onOpen,
                  ),
                  OnboardingLayout.note(l10n.onboardingRevisitSettings),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// A section with one segment per part (filled: done, outlined: skipped
  /// or not answered) and the names of the parts that are not done.
  Widget _section(
    BuildContext context,
    OnboardingSection section,
    String title,
  ) {
    final l10n = AppLocalizations.of(context);
    final steps = [
      for (final s in OnboardingStep.values)
        if (s.section == section) s,
    ];
    final done = [
      for (final s in steps) progress.statusOf(s) == StepStatus.done,
    ];
    final finished = done.where((d) => d).length;
    final open = [
      for (final (i, s) in steps.indexed)
        if (!done[i]) _partName(context, s),
    ];
    final single = steps.length == 1;

    final String status;
    final Color color;
    String? note;
    var noteColor = AppColors.actionPink;
    if (finished == steps.length) {
      status = single
          ? '✓ ${l10n.onboardingDone}'
          : '✓ ${l10n.onboardingPartsShort(finished, steps.length)}';
      color = AppColors.colorPressed;
    } else if (finished == 0) {
      status = l10n.onboardingSkipped;
      color = AppColors.actionPink;
      if (single) {
        note = l10n.onboardingTapToSetUp;
        noteColor = OnboardingColors.mutedText;
      } else {
        note = l10n.onboardingSkippedList(open.join(', '));
      }
    } else {
      status = l10n.onboardingPartsShort(finished, steps.length);
      color = AppColors.ink;
      note = l10n.onboardingSkippedList(open.join(', '));
    }

    return _SetupRow(
      title: title,
      status: status,
      statusColor: color,
      parts: done,
      note: note,
      noteColor: noteColor,
      onTap: () => onReview(section),
    );
  }

  static String _partName(BuildContext context, OnboardingStep step) {
    final l10n = AppLocalizations.of(context);
    return switch (step) {
      OnboardingStep.permissions => l10n.onboardingPartPermissions,
      OnboardingStep.personal => l10n.onboardingPartPersonal,
      OnboardingStep.homeLocation => l10n.personalHomeLocation,
      OnboardingStep.medicalBasics => l10n.onboardingPartMedicalBasics,
      OnboardingStep.medicalDetails => l10n.onboardingPartMedicalDetails,
      OnboardingStep.healthHistory => l10n.onboardingPartHealthHistory,
      OnboardingStep.implantsSurgeries => l10n.onboardingPartImplants,
      OnboardingStep.emergencyContacts => l10n.medicalContactsTitle,
      OnboardingStep.preferences => l10n.onboardingPartPreferences,
    };
  }
}

/// "SETUP COMPLETE" card with the mascot.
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
                  AppLocalizations.of(context).onboardingSetupComplete,
                  style: AppTextStyles.label.copyWith(
                    color: AppColors.colorPressed,
                    fontSize: 13,
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  AppLocalizations.of(context).onboardingAllSet,
                  style: AppTextStyles.heroName.copyWith(fontSize: 28),
                ),
                const SizedBox(height: 8),
                Text(
                  AppLocalizations.of(context).onboardingProfileReady,
                  style: AppTextStyles.body.copyWith(
                    fontSize: 15,
                    color: OnboardingColors.mutedText,
                  ),
                ),
              ],
            ),
          ),
          Image.asset(
            'assets/illustrations/ai_assistant.png',
            width: 104,
            excludeFromSemantics: true,
          ),
        ],
      ),
    );
  }
}

/// One row of "Your setup": title and state, optional segments (one per
/// part) and a note. With [onTap] it opens that section again.
class _SetupRow extends StatelessWidget {
  const _SetupRow({
    required this.title,
    required this.status,
    required this.statusColor,
    this.parts,
    this.note,
    this.noteColor = OnboardingColors.mutedText,
    this.onTap,
    this.disabled = false,
  });

  final String title;
  final String status;
  final Color statusColor;

  /// Done (true) or not, per part.
  final List<bool>? parts;
  final String? note;
  final Color noteColor;
  final VoidCallback? onTap;
  final bool disabled;

  static const _disabledFill = Color(0xFFF6F4F8);

  @override
  Widget build(BuildContext context) {
    final parts = this.parts;
    final note = this.note;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: disabled ? _disabledFill : AppColors.colorSoft,
        borderRadius: BorderRadius.circular(AppRadius.field),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.field),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 11, 10, 11),
            child: Row(
              spacing: 8,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 6,
                    children: [
                      Row(
                        spacing: 8,
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: AppTextStyles.label.copyWith(
                                fontSize: 15.5,
                                color: disabled
                                    ? OnboardingColors.mutedText
                                    : AppColors.ink,
                              ),
                            ),
                          ),
                          Text(
                            status,
                            style: AppTextStyles.label.copyWith(
                              fontSize: 14,
                              color: statusColor,
                            ),
                          ),
                        ],
                      ),
                      if (parts != null) _PartsBar(parts),
                      if (note != null)
                        Text(
                          note,
                          style: AppTextStyles.body.copyWith(
                            fontSize: 13,
                            color: noteColor,
                          ),
                        ),
                    ],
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
    );
  }
}

/// One small segment per part: filled when done, outlined when not.
class _PartsBar extends StatelessWidget {
  const _PartsBar(this.parts, {this.width});

  final List<bool> parts;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final segment = width ?? (parts.length <= 2 ? 72.0 : 34.0);
    return Row(
      spacing: 4,
      children: [
        for (final done in parts)
          Container(
            width: segment,
            height: 6,
            decoration: BoxDecoration(
              color: done ? AppColors.colorBrand : AppColors.white,
              borderRadius: BorderRadius.circular(3),
              border: done
                  ? null
                  : Border.all(
                      color: OnboardingColors.progressBorder,
                      width: 1.2,
                    ),
            ),
          ),
      ],
    );
  }
}

/// Explains the segments: done and skipped.
class _Legend extends StatelessWidget {
  const _Legend({required this.done, required this.skipped});

  final String done;
  final String skipped;

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyles.body.copyWith(
      fontSize: 12.5,
      color: OnboardingColors.mutedText,
    );
    return Wrap(
      spacing: 14,
      runSpacing: 6,
      children: [
        for (final (isDone, text) in [(true, done), (false, skipped)])
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 6,
            children: [
              _PartsBar([isDone], width: 16),
              Text(text, style: style),
            ],
          ),
      ],
    );
  }
}
