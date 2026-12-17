import 'dart:async';

import 'package:go_router/go_router.dart';

import 'package:material_ui/material_ui.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/data/repositories.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/storage/settings_scope.dart';
import '../../../core/theme/theme.dart';
import '../data/onboarding_progress.dart';
import 'steps/about_you_steps.dart';
import 'steps/medical_steps.dart';
import 'steps/permissions_step.dart';
import 'steps/preferences_step.dart';
import 'steps/ready_step.dart';
import 'widgets/onboarding_layout.dart';
import '../../../l10n/app_localizations.dart';

/// The first-launch setup after sign-in, one step at a time.
///
/// Every answer is saved when the user taps "Continue" and the step is
/// marked done; "Skip for now" marks it skipped. Closing the app mid-way
/// therefore loses nothing: the next start opens the first step not answered
/// yet. "Finish setup later" leaves the setup once the required steps are
/// done; Home then offers the steps that are not done ([resume]).
///
/// The summary at the end opens any part again ("review"): its steps are
/// shown in order, then the summary comes back.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, this.resume = false});

  /// Opened again from Home: skipped steps are shown too, and leaving
  /// returns to where the user came from.
  final bool resume;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final OnboardingStore _store;
  late final String _userId;
  bool _started = false;

  /// Null: the summary ("Ready").
  OnboardingStep? _step;

  /// Steps shown in this visit, for "Back" (null: the summary).
  final _history = <OnboardingStep?>[];

  /// Set while a part is opened from the summary.
  OnboardingSection? _reviewing;

  /// The screens are switching: taps on either of them are ignored, so a
  /// double tap on "Continue" cannot answer the next step too.
  bool _switching = false;
  Timer? _switchTimer;

  static const _switchDuration = Duration(milliseconds: 260);

  OnboardingProgress get _progress => _store.of(_userId);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    _store = OnboardingStore(SettingsScope.read(context));
    _userId = RepositoriesScope.of(context).currentUser.require();
    _step = _progress.next(resume: widget.resume);
  }

  @override
  void dispose() {
    _switchTimer?.cancel();
    super.dispose();
  }

  /// Shows another screen. Called only from user actions.
  void _go(VoidCallback change) {
    setState(() {
      change();
      _switching = true;
    });
    _switchTimer?.cancel();
    _switchTimer = Timer(_switchDuration, () {
      if (mounted) setState(() => _switching = false);
    });
  }

  /// [step] is the step the answer belongs to: a late call from a screen
  /// that is no longer shown (a second tap, a slow save) is ignored.
  Future<void> _answer(OnboardingStep step, StepStatus status) async {
    if (_step != step || _switching) return;
    await _store.mark(_userId, step, status);
    if (!mounted || _step != step) return;
    _go(() {
      _history.add(step);
      _step = _nextAfter(step);
      if (_step == null) _reviewing = null;
    });
  }

  OnboardingStep? _nextAfter(OnboardingStep step) {
    final reviewing = _reviewing;
    if (reviewing != null) {
      // The rest of the part being reviewed, whatever its status.
      final rest = OnboardingStep.values
          .skip(step.index + 1)
          .where((s) => s.section == reviewing);
      return rest.isEmpty ? null : rest.first;
    }
    // Revisited steps (via Back) are followed by the next open one.
    return _progress.next(after: step, resume: widget.resume);
  }

  /// From the summary: open the first step of [section].
  void _review(OnboardingSection section) {
    if (_switching) return;
    final first = OnboardingStep.values.firstWhere((s) => s.section == section);
    _go(() {
      _history.add(null);
      _reviewing = section;
      _step = first;
    });
  }

  void _back() {
    if (_switching) return;
    if (_history.isEmpty) {
      if (widget.resume) {
        _leave();
        return;
      }
      // Opened in the middle (the earlier steps were answered before the
      // app was closed): Back goes to the step before, in the setup order.
      final step = _step;
      final index = step == null ? OnboardingStep.values.length : step.index;
      if (index > 0) {
        _go(() => _step = OnboardingStep.values[index - 1]);
        return;
      }
      // The very first step: the only way back is to sign out.
      _useAnotherAccount();
      return;
    }
    _go(() {
      _step = _history.removeLast();
      if (_step == null) _reviewing = null;
    });
  }

  /// Back from the first step after sign-in: the only way back is to sign
  /// out, e.g. to use another Google account. Asked first; answers already
  /// given stay with this account.
  Future<void> _useAnotherAccount() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.of(context).onboardingUseAnotherAccountTitle),
        content: Text(AppLocalizations.of(context).onboardingUseAnotherAccountText),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(AppLocalizations.of(context).onboardingStay),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(AppLocalizations.of(context).settingsSignOut),
          ),
        ],
      ),
    );
    if (confirmed == true) await authController.signOut();
  }

  /// The required steps are done (or the setup was left once already), so
  /// the user may go to the app.
  bool get _canLeave => widget.resume || _progress.requiredDone;

  /// "Finish setup later", or the end: the app opens normally from now on.
  Future<void> _leave() async {
    await _store.settle(_userId);
    if (!mounted) return;
    if (widget.resume && context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final step = _step;
    final nav = step == null
        ? null
        : StepNav(
            step: step,
            done: () => _answer(step, StepStatus.done),
            skip: () => _answer(step, StepStatus.skipped),
            back: _back,
            later: _canLeave ? _leave : null,
          );

    return PopScope(
      // The system back button does what "Back" does.
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: AnimatedSwitcher(
        duration: _switchDuration,
        // Fade through: the old screen fades out, then the new one fades
        // in. Two full screens never show through each other.
        switchInCurve: const Interval(0.5, 1, curve: Curves.easeOut),
        switchOutCurve: const Interval(0.5, 1, curve: Curves.easeIn),
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: IgnorePointer(ignoring: _switching, child: child),
        ),
        child: KeyedSubtree(
          key: ValueKey(step),
          child: nav == null
              ? ReadyStep(
                  progress: _progress,
                  onOpen: _leave,
                  onReview: _review,
                )
              : switch (nav.step) {
                  OnboardingStep.permissions => PermissionsStep(nav: nav),
                  OnboardingStep.personal => PersonalStep(nav: nav),
                  OnboardingStep.homeLocation => HomeLocationStep(nav: nav),
                  OnboardingStep.medicalBasics => MedicalBasicsStep(nav: nav),
                  OnboardingStep.medicalDetails => MedicalDetailsStep(nav: nav),
                  OnboardingStep.healthHistory => HealthHistoryStep(nav: nav),
                  OnboardingStep.implantsSurgeries => ImplantsSurgeriesStep(
                    nav: nav,
                  ),
                  OnboardingStep.emergencyContacts => EmergencyContactsStep(
                    nav: nav,
                  ),
                  OnboardingStep.preferences => PreferencesStep(nav: nav),
                },
        ),
      ),
    );
  }
}

/// Runs a step's [save]. On failure tells the user and returns false, so the
/// step stays open with its answers and "Continue" can be tapped again.
Future<bool> trySave(BuildContext context, Future<void> Function() save) async {
  try {
    await save();
    return true;
  } catch (error) {
    debugPrint('Onboarding: could not save: $error');
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).onboardingCouldNotSave)));
    }
    return false;
  }
}

/// What a step needs from the flow: where it is and how to move on.
class StepNav {
  const StepNav({
    required this.step,
    required this.done,
    required this.skip,
    required this.back,
    required this.later,
  });

  final OnboardingStep step;

  /// Call after saving the step's answers.
  final Future<void> Function() done;
  final Future<void> Function() skip;
  final VoidCallback back;

  /// "Finish setup later"; null while a required step is not done.
  final Future<void> Function()? later;

  /// The step screen with the flow's header, Back / Skip and footnote.
  /// Required steps have no "Skip for now".
  Widget layout(
    BuildContext context, {
    required String name,
    required String title,
    required String description,
    required List<Widget> children,
    required Widget primary,
    bool requirementMet = false,
  }) {
    final parts = step.partsInSection;
    final counter = parts > 1 ? '  ${step.partInSection}/$parts' : '';
    final later = this.later;
    return OnboardingLayout(
      section: step.section,
      kicker: AppLocalizations.of(context).onboardingStepKicker(step.section.index + 1, '$name$counter'),
      title: title,
      description: description,
      onBack: back,
      onSkip: step.required ? null : skip,
      primary: primary,
      footnote: later == null
          ? OnboardingLayout.note(
              step.required && !requirementMet
                  ? AppLocalizations.of(context).onboardingAddNameToContinue
                  : AppLocalizations.of(context).onboardingUpdateLater,
            )
          : Center(
              child: TextButton(
                onPressed: later,
                child: Text(
                  AppLocalizations.of(context).onboardingFinishSetupLater,
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.colorPressed,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
      children: [
        for (final (i, child) in children.indexed) ...[
          if (i > 0) const SizedBox(height: 16),
          child,
        ],
      ],
    );
  }
}
