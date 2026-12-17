import 'dart:async';

import 'dart:math' show Point;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/location/location_service.dart';
import '../../../../core/location/show_location_problem.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../data/models/personal_info.dart';
import '../../../../l10n/app_localizations.dart';

/// Map tiles: OpenFreeMap (free, no API key, OpenStreetMap data). MapLibre
/// shows the required attribution itself, so keep `attributionEnabled`.
const _mapStyle = MapLibreStyles.openfreemapLiberty;

/// The point under the pin and its name, while the user picks a home.
class HomeLocationDraft {
  const HomeLocationDraft({
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.resolving,
  });

  final double latitude;
  final double longitude;

  /// Street address from reverse geocoding; null while unknown.
  final String? address;

  /// The address is being looked up: saving now would store coordinates.
  final bool resolving;

  FallbackLocation toLocation() => FallbackLocation(
    label: address ?? formatCoordinates(latitude, longitude),
    latitude: latitude,
    longitude: longitude,
  );
}

/// Map with a fixed pin in the middle, the address under it and "Use my
/// current location". Used by the Home address screen and the onboarding.
/// Reports every resolved point with [onChanged]; saving is up to the parent.
class HomeLocationPicker extends StatefulWidget {
  const HomeLocationPicker({
    super.key,
    required this.initial,
    required this.onChanged,
    this.mapHeight,
    this.location = const LocationService(),
  });

  /// The saved home, or null to start in the centre of Košice.
  final FallbackLocation? initial;
  final ValueChanged<HomeLocationDraft> onChanged;

  /// Null: the map fills the space it gets (full screen). A fixed height
  /// when it sits in a scrolling form.
  final double? mapHeight;
  final LocationService location;

  @override
  State<HomeLocationPicker> createState() => _HomeLocationPickerState();
}

class _HomeLocationPickerState extends State<HomeLocationPicker> {
  static const _zoom = 15.5;

  MapLibreMapController? _map;
  late ({double latitude, double longitude}) _point;
  String? _address;
  bool _resolving = false;
  int _resolveRun = 0;
  Timer? _resolveDelay;
  bool _locating = false;

  LocationService get _location => widget.location;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _point = initial == null
        ? kosiceCentre
        : (latitude: initial.latitude, longitude: initial.longitude);
    _address = initial?.label;
    if (initial == null) _resolve();
  }

  @override
  void dispose() {
    _resolveDelay?.cancel();
    super.dispose();
  }

  void _report() => widget.onChanged(
    HomeLocationDraft(
      latitude: _point.latitude,
      longitude: _point.longitude,
      address: _address,
      resolving: _resolving,
    ),
  );

  void _onCameraIdle() {
    final target = _map?.cameraPosition?.target;
    if (target == null) return;
    final moved =
        (target.latitude - _point.latitude).abs() > 1e-6 ||
        (target.longitude - _point.longitude).abs() > 1e-6;
    if (!moved) return;
    setState(() {
      _point = (latitude: target.latitude, longitude: target.longitude);
      _address = null;
    });
    // Geocode once the map rests, not on every small move.
    _resolveDelay?.cancel();
    _resolveDelay = Timer(const Duration(milliseconds: 400), _resolve);
  }

  void _onMapClick(Point<double> _, LatLng coordinates) {
    _map?.animateCamera(CameraUpdate.newLatLng(coordinates));
  }

  Future<void> _resolve() async {
    final run = ++_resolveRun;
    final point = _point;
    setState(() => _resolving = true);
    _report();
    final names = await _location.placeNames(point.latitude, point.longitude);
    // A newer move started another lookup; this answer is outdated.
    if (!mounted || run != _resolveRun) return;
    setState(() {
      _address = names?.address;
      _resolving = false;
    });
    _report();
  }

  Future<void> _useCurrentPosition() async {
    setState(() => _locating = true);
    final result = await _location.currentPosition();
    if (!mounted) return;
    setState(() => _locating = false);
    switch (result) {
      case PositionFound(:final latitude, :final longitude):
        await _map?.animateCamera(
          CameraUpdate.newLatLngZoom(LatLng(latitude, longitude), _zoom),
        );
      case PositionFailed(:final problem):
        showLocationProblem(context, problem, _location);
    }
  }

  @override
  Widget build(BuildContext context) {
    final address =
        _address ??
        (_resolving
            ? AppLocalizations.of(context).homeLocationFinding
            : formatCoordinates(_point.latitude, _point.longitude));
    final height = widget.mapHeight;
    final map = ClipRRect(
      borderRadius: BorderRadius.circular(height == null ? 0 : 16),
      child: _buildMap(),
    );

    final controls = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.m,
      children: [
        Text(AppLocalizations.of(context).homeLocationHint, style: AppTextStyles.meta),
        Row(
          spacing: AppSpacing.s,
          children: [
            const Icon(
              Icons.home_outlined,
              size: 20,
              color: AppColors.colorBrand,
            ),
            Expanded(
              child: Text(
                address,
                style: AppTextStyles.detailStrong,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        AppButton(
          variant: AppButtonVariant.soft,
          leading: _locating
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.colorPressed,
                  ),
                )
              : const Icon(Icons.my_location),
          expanded: true,
          onTap: _locating ? null : _useCurrentPosition,
          child: Text(AppLocalizations.of(context).homeLocationUseCurrent),
        ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.m,
      children: [
        if (height == null)
          Expanded(child: map)
        else
          SizedBox(height: height, child: map),
        // Full screen: the map goes edge to edge, the text keeps the
        // screen margins. In a form the form's padding applies.
        if (height == null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
            child: controls,
          )
        else
          controls,
      ],
    );
  }

  Widget _buildMap() {
    return Stack(
      children: [
        Positioned.fill(
          child: MapLibreMap(
            styleString: _mapStyle,
            initialCameraPosition: CameraPosition(
              target: LatLng(_point.latitude, _point.longitude),
              zoom: _zoom,
            ),
            trackCameraPosition: true,
            onMapCreated: (controller) => _map = controller,
            onCameraIdle: _onCameraIdle,
            onMapClick: _onMapClick,
            rotateGesturesEnabled: false,
            tiltGesturesEnabled: false,
            compassEnabled: false,
            // Inside a scrolling form the map keeps its own drags.
            gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
              Factory<OneSequenceGestureRecognizer>(EagerGestureRecognizer.new),
            },
            // Required: OpenFreeMap / OpenMapTiles / OpenStreetMap credits.
            attributionEnabled: true,
          ),
        ),
        // The pin stays in the middle; the map moves under it.
        const IgnorePointer(
          child: Center(
            child: Padding(
              // Lifts the icon so its tip, not its centre, marks the point.
              padding: EdgeInsets.only(bottom: 40),
              child: Icon(
                Icons.location_on,
                size: 44,
                color: AppColors.colorBrand,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
