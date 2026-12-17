import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../widgets/app_snack_bar.dart';
import 'location_service.dart';

/// Explains why the position could not be read, with a way to fix it.
/// Shared by the chat and the home address screen.
void showLocationProblem(
  BuildContext context,
  LocationProblem problem,
  LocationService location, {
  String? extra,
}) {
  final l10n = AppLocalizations.of(context);
  final (message, actionLabel, action) = switch (problem) {
    LocationProblem.serviceDisabled => (
        l10n.locationServiceOff,
        l10n.locationTurnOn,
        location.openLocationSettings,
      ),
    LocationProblem.denied => (
        l10n.locationPermissionDenied,
        null,
        null,
      ),
    LocationProblem.deniedForever => (
        l10n.locationBlocked,
        l10n.commonSettings,
        location.openAppSettings,
      ),
    LocationProblem.unavailable => (
        l10n.locationUnavailable,
        null,
        null,
      ),
  };

  showAppSnackBar(
    context,
    extra == null ? message : '$message $extra',
    actionLabel: actionLabel,
    onAction: action,
  );
}
