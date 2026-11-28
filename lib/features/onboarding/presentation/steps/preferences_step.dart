import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';

import '../../../../core/data/repositories.dart';
import '../../../../core/storage/consent.dart';
import '../../../../core/theme/theme.dart';
import '../../../profile/data/models/user_settings.dart';
import '../onboarding_screen.dart';
import '../widgets/onboarding_controls.dart';
import '../widgets/onboarding_layout.dart';

/// Figma "07 · Reminders and privacy": reminders, and whether the medical
/// card may go to the assistant. Sharing is off unless the user turns it on.
class PreferencesStep extends StatefulWidget {
  const PreferencesStep({super.key, required this.nav});

  final StepNav nav;

  @override
  State<PreferencesStep> createState() => _PreferencesStepState();
}

class _PreferencesStepState extends State<PreferencesStep> {
  UserSettings? _settings;
  bool _shareCard = false;
  bool _busy = false;
  bool _loading = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loading) return;
    _loading = true;
    final repositories = RepositoriesScope.of(context);
    repositories.userSettings.get().then((s) async {
      final share = await repositories.consents.isValid(ConsentType.aiContext);
      if (!mounted) return;
      setState(() {
        _settings = s;
        _shareCard = share;
      });
    });
  }

  Future<void> _continue() async {
    final settings = _settings;
    if (settings == null) return;
    setState(() => _busy = true);
    final repositories = RepositoriesScope.of(context);
    final saved = await trySave(context, () async {
      await repositories.userSettings.save(settings);
      final consents = repositories.consents;
      final shared = await consents.isValid(ConsentType.aiContext);
      if (_shareCard && !shared) {
        // The card is only sent through the chat, which needs its own consent.
        if (!await consents.isValid(ConsentType.aiChat)) {
          await consents.grant(ConsentType.aiChat);
        }
        await consents.grant(ConsentType.aiContext);
      } else if (!_shareCard && shared) {
        await consents.revoke(ConsentType.aiContext);
      }
    });
    if (!saved) {
      if (mounted) setState(() => _busy = false);
      return;
    }
    await widget.nav.done();
  }

  @override
  Widget build(BuildContext context) {
    final s = _settings;
    return widget.nav.layout(
      context,
      name: context.l10n.preferencesSection,
      title: context.l10n.prefTitle,
      description: context.l10n.prefDescription,
      children: [
        OnboardingSwitch(
          title: context.l10n.medicationReminders,
          text: context.l10n.medicationRemindersText,
          value: s?.medicationRemindersEnabled ?? false,
          onChanged: s == null
              ? null
              : (v) => setState(
                  () => _settings = s.copyWith(medicationRemindersEnabled: v),
                ),
        ),
        OnboardingSwitch(
          title: context.l10n.moodCheckIn,
          text: context.l10n.moodCheckInText,
          value: s?.moodRemindersEnabled ?? false,
          onChanged: s == null
              ? null
              : (v) => setState(
                  () => _settings = s.copyWith(moodRemindersEnabled: v),
                ),
        ),
        Text(context.l10n.privacyChoices, style: AppTextStyles.title),
        OnboardingSwitch(
          title: context.l10n.personalizeAi,
          text: context.l10n.personalizeAiText,
          value: _shareCard,
          onChanged: (v) => setState(() => _shareCard = v),
        ),
        OnboardingInfo(
          title: context.l10n.choicesYoursTitle,
          text: context.l10n.choicesYoursText,
        ),
      ],
      primary: OnboardingLayout.continueButton(
        label: context.l10n.reviewMySetup,
        onTap: _busy || s == null ? null : _continue,
      ),
    );
  }
}
