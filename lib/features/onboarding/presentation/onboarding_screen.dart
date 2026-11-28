import 'package:go_router/go_router.dart';

import '../../../l10n/l10n.dart';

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

  Future<void> _answer(StepStatus status) async {
    final step = _step;
    if (step == null) return;
    await _store.mark(_userId, step, status);
    if (!mounted) return;
    setState(() {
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
    final first = OnboardingStep.values.firstWhere((s) => s.section == section);
    setState(() {
      _history.add(null);
      _reviewing = section;
      _step = first;
    });
  }

  void _back() {
    if (_history.isEmpty) {
      if (widget.resume) {
        _leave();
      } else {
        _useAnotherAccount();
      }
      return;
    }
    setState(() {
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
        title: Text(context.l10n.useAnotherAccountTitle),
        content: Text(context.l10n.useAnotherAccountText),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.stay),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.l10n.signOut),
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
            done: () => _answer(StepStatus.done),
            skip: () => _answer(StepStatus.skipped),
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
        duration: const Duration(milliseconds: 220),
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
          .showSnackBar(SnackBar(content: Text(context.l10n.couldNotSave)));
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
  }) {
    final parts = step.partsInSection;
    final counter = parts > 1 ? '  ${step.partInSection}/$parts' : '';
    final later = this.later;
    return OnboardingLayout(
      section: step.section,
      kicker: context.l10n.stepKicker(step.section.index + 1, '$name$counter'),
      title: title,
      description: description,
      onBack: back,
      onSkip: step.required ? null : skip,
      primary: primary,
      footnote: later == null
          ? OnboardingLayout.note(
              step.required
                  ? context.l10n.addNameToContinue
                  : context.l10n.updateLater,
            )
          : Center(
              child: TextButton(
                onPressed: later,
                child: Text(
                  context.l10n.finishSetupLater,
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
