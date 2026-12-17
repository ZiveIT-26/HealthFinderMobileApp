import 'package:material_ui/material_ui.dart';

import 'package:speech_to_text/speech_to_text.dart';

import '../../../../core/location/location_service.dart';
import '../onboarding_screen.dart';
import '../widgets/onboarding_controls.dart';
import '../widgets/onboarding_layout.dart';
import '../../../../l10n/app_localizations.dart';

/// Permissions: each switch shows the real state of the permission and
/// acts at once.
///
/// - Turned on while Android may still ask: the system dialog is shown.
/// - Turned on while blocked ("Don't allow" twice, or off in the phone's
///   settings): Android shows no dialog any more, so a dialog explains it
///   and opens the app's settings.
/// - Turned off while allowed: the app cannot take a permission back, so
///   the same dialog explains how to do it in the settings.
///
/// The state is read again when the user comes back from the settings.
/// Notifications are asked later, when the user turns on a reminder: the
/// app has no reminders to send yet.
class PermissionsStep extends StatefulWidget {
  const PermissionsStep({super.key, required this.nav});

  final StepNav nav;

  @override
  State<PermissionsStep> createState() => _PermissionsStepState();
}

class _PermissionsStepState extends State<PermissionsStep>
    with WidgetsBindingObserver {
  final _location = const LocationService();
  final _speech = SpeechToText();

  LocationAccess? _locationAccess;
  bool _microphoneAllowed = false;

  /// A system dialog is open; the switches wait for its answer.
  bool _asking = false;

  /// Android will not show its dialog any more. Geolocator reports this as
  /// a plain "denied", so the app guesses: the answer came without a dialog
  /// (too fast to have been read), or the user said no before (Android
  /// stops asking after the second "Don't allow").
  bool _locationBlocked = false;
  static int _locationDenials = 0;
  static int _microphoneDenials = 0;

  /// Faster than anyone can read and answer the system dialog.
  static const _noDialog = Duration(milliseconds: 1000);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refresh();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Back from the phone's settings: the permissions may have changed.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && !_asking) _refresh();
  }

  Future<void> _refresh() async {
    final location = await _location.access();
    final microphone = await _microphoneGranted();
    if (!mounted) return;
    setState(() {
      _locationAccess = location;
      _microphoneAllowed = microphone;
      if (location == LocationAccess.allowed) _locationBlocked = false;
    });
  }

  Future<bool> _microphoneGranted() async {
    try {
      return await _speech.hasPermission;
    } catch (error) {
      debugPrint('Microphone permission: $error');
      return false;
    }
  }

  Future<void> _toggleLocation(bool on) async {
    final name = AppLocalizations.of(context).onboardingPermLocation;
    switch (_locationAccess) {
      case LocationAccess.allowed:
        if (!on) await _explainSettings(name, turnOff: true);
      case LocationAccess.deniedForever:
        if (on) await _explainSettings(name, turnOff: false);
      case LocationAccess.serviceDisabled:
        // The phone's location switch, not the app's permission.
        if (on) await _location.openLocationSettings();
      case LocationAccess.notAsked || null:
        if (!on) return;
        if (_locationBlocked) {
          await _explainSettings(name, turnOff: false);
          return;
        }
        setState(() => _asking = true);
        final watch = Stopwatch()..start();
        final access = await _location.requestPermission();
        final noDialog = watch.elapsed < _noDialog;
        if (!mounted) return;
        if (access != LocationAccess.allowed) _locationDenials++;
        final blocked = access == LocationAccess.deniedForever ||
            (access == LocationAccess.notAsked &&
                (noDialog || _locationDenials > 1));
        setState(() {
          _asking = false;
          _locationAccess = access;
          _locationBlocked = blocked;
        });
        if (blocked) await _explainSettings(name, turnOff: false);
    }
  }

  Future<void> _toggleMicrophone(bool on) async {
    final name = AppLocalizations.of(context).onboardingPermMicrophone;
    if (_microphoneAllowed) {
      if (!on) await _explainSettings(name, turnOff: true);
      return;
    }
    if (!on) return;
    setState(() => _asking = true);
    final watch = Stopwatch()..start();
    try {
      // Initializing speech recognition shows the microphone dialog.
      await _speech.initialize();
    } catch (error) {
      debugPrint('Microphone permission: $error');
    }
    final noDialog = watch.elapsed < _noDialog;
    final granted = await _microphoneGranted();
    if (!mounted) return;
    setState(() {
      _asking = false;
      _microphoneAllowed = granted;
    });
    if (!granted) _microphoneDenials++;
    // Only the settings can change it now. After a first plain "Don't
    // allow" the switch just stays off.
    if (!granted && (noDialog || _microphoneDenials > 1)) {
      await _explainSettings(name, turnOff: false);
    }
  }

  /// Tells why the app cannot change [name] itself and offers the app's
  /// page in the phone settings (Android has no public link straight to
  /// its permissions list).
  Future<void> _explainSettings(String name, {required bool turnOff}) async {
    final l10n = AppLocalizations.of(context);
    final open = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          turnOff ? l10n.onboardingPermTurnOffTitle : l10n.onboardingPermBlockedTitle(name),
        ),
        content: Text(
          turnOff ? l10n.onboardingPermTurnOffText(name) : l10n.onboardingPermBlockedText(name),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.homeLocationOpenSettings),
          ),
        ],
      ),
    );
    if (open == true) await _location.openAppSettings();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final access = _locationAccess;
    final locationAllowed = access == LocationAccess.allowed;
    return widget.nav.layout(
      context,
      name: l10n.onboardingPermissionsSection,
      title: l10n.onboardingPermTitle,
      description: l10n.onboardingPermDescription,
      children: [
        OnboardingSwitch(
          title: l10n.onboardingPermLocation,
          text: switch (access) {
            LocationAccess.allowed => l10n.onboardingPermAllowed,
            LocationAccess.deniedForever => l10n.onboardingPermLocationBlocked,
            _ when _locationBlocked => l10n.onboardingPermLocationBlocked,
            LocationAccess.serviceDisabled => l10n.homeLocationServiceOff,
            _ => l10n.onboardingPermLocationText,
          },
          value: locationAllowed,
          onChanged: _asking ? null : _toggleLocation,
        ),
        OnboardingSwitch(
          title: l10n.onboardingPermMicrophone,
          text: _microphoneAllowed ? l10n.onboardingPermAllowed : l10n.onboardingPermMicrophoneText,
          value: _microphoneAllowed,
          onChanged: _asking ? null : _toggleMicrophone,
        ),
        OnboardingInfo(
          title: l10n.onboardingPermChangeLaterTitle,
          text: l10n.onboardingPermChangeLaterText,
        ),
      ],
      primary: OnboardingLayout.continueButton(onTap: widget.nav.done),
    );
  }
}
