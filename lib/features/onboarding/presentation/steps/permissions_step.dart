import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';

import 'package:speech_to_text/speech_to_text.dart';

import '../../../../core/location/location_service.dart';
import '../onboarding_screen.dart';
import '../widgets/onboarding_controls.dart';
import '../widgets/onboarding_layout.dart';

/// Figma "02b · Permissions": what the user wants to allow.
///
/// Each switch shows the real state of the permission:
/// - allowed: on; tapping it opens the phone's settings (the app cannot take
///   a permission back by itself);
/// - not decided yet: the user's choice; the system dialog is shown on
///   "Continue", only for the switches that are on;
/// - blocked ("Don't allow" twice, or off in the phone's settings): Android
///   shows no dialog any more, so "Continue" tells the user and offers the
///   settings instead.
///
/// The choices are kept when the user comes back with "Back".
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
  // Survive leaving the step with "Back" and coming back to it.
  static bool _wantLocation = true;
  static bool _wantMicrophone = false;

  final _location = const LocationService();
  final _speech = SpeechToText();

  LocationAccess? _locationAccess;
  bool _microphoneAllowed = false;
  bool _busy = false;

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
    if (state == AppLifecycleState.resumed) _refresh();
  }

  Future<void> _refresh() async {
    final location = await _location.access();
    var microphone = false;
    try {
      microphone = await _speech.hasPermission;
    } catch (error) {
      debugPrint('Microphone permission: $error');
    }
    if (!mounted) return;
    setState(() {
      _locationAccess = location;
      _microphoneAllowed = microphone;
    });
  }

  Future<void> _continue() async {
    setState(() => _busy = true);
    final l10n = context.l10n;
    final blocked = <String>[];

    if (_wantLocation && _locationAccess != LocationAccess.allowed) {
      final access = await _location.requestPermission();
      if (access == LocationAccess.deniedForever) {
        blocked.add(l10n.permLocation);
      }
    }
    if (_wantMicrophone && !_microphoneAllowed) {
      try {
        // Initializing speech recognition shows the microphone dialog.
        await _speech.initialize();
        if (!await _speech.hasPermission) {
          blocked.add(l10n.permMicrophone);
        }
      } catch (error) {
        debugPrint('Microphone permission: $error');
      }
    }

    if (blocked.isNotEmpty && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.permBlocked(blocked.join(', '))),
          action: SnackBarAction(
            label: context.l10n.settings,
            onPressed: _location.openAppSettings,
          ),
        ),
      );
    }
    await widget.nav.done();
  }

  @override
  Widget build(BuildContext context) {
    final locationAllowed = _locationAccess == LocationAccess.allowed;
    final locationBlocked = _locationAccess == LocationAccess.deniedForever;
    return widget.nav.layout(
      context,
      name: context.l10n.permissionsSection,
      title: context.l10n.permTitle,
      description: context.l10n.permDescription,
      children: [
        OnboardingSwitch(
          title: context.l10n.permLocation,
          text: locationAllowed
              ? context.l10n.permAllowed
              : locationBlocked
              ? context.l10n.permLocationBlocked
              : context.l10n.permLocationText,
          value: locationAllowed || (!locationBlocked && _wantLocation),
          onChanged: locationAllowed || locationBlocked
              ? (_) => _location.openAppSettings()
              : (v) => setState(() => _wantLocation = v),
        ),
        OnboardingSwitch(
          title: context.l10n.permMicrophone,
          text: _microphoneAllowed
              ? context.l10n.permAllowed
              : context.l10n.permMicrophoneText,
          value: _microphoneAllowed || _wantMicrophone,
          onChanged: _microphoneAllowed
              ? (_) => _location.openAppSettings()
              : (v) => setState(() => _wantMicrophone = v),
        ),
        OnboardingInfo(
          title: context.l10n.permChangeLaterTitle,
          text: context.l10n.permChangeLaterText,
        ),
      ],
      primary: OnboardingLayout.continueButton(onTap: _busy ? null : _continue),
    );
  }
}
