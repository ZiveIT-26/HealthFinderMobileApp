import 'package:go_router/go_router.dart';

import '../../../../l10n/l10n.dart';

import 'package:material_ui/material_ui.dart';

import '../../../../core/data/repositories.dart';
import '../../../../core/location/location_service.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/page_header.dart';
import '../../data/models/personal_info.dart';
import '../widgets/home_location_picker.dart';

/// Sets the home address, used for doctor search when the current position
/// is not shared. Two ways: move the map under the pin (or tap the map), or
/// "Use my current location". The name comes from reverse geocoding on the
/// device and is saved in `personal_info.fallbackLocation*`.
///
/// Pops with the saved [FallbackLocation], or nothing when the user leaves
/// without saving (or removes it).
class HomeLocationScreen extends StatefulWidget {
  const HomeLocationScreen({
    super.key,
    this.location = const LocationService(),
  });

  final LocationService location;

  @override
  State<HomeLocationScreen> createState() => _HomeLocationScreenState();
}

class _HomeLocationScreenState extends State<HomeLocationScreen>
    with WidgetsBindingObserver {
  /// Saved home, loaded once. Null when none is saved.
  FallbackLocation? _saved;
  bool _loadStarted = false;

  /// [_saved] is loaded; the map can be created.
  bool _ready = false;

  HomeLocationDraft? _draft;
  bool _saving = false;
  LocationAccess? _access;

  LocationService get _location => widget.location;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refreshAccess();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_loadStarted) _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Back from the system settings: the permission may have changed.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refreshAccess();
  }

  Future<void> _load() async {
    _loadStarted = true;
    final info = await RepositoriesScope.of(context).personalInfo.get();
    if (!mounted) return;
    setState(() {
      _saved = info.fallbackLocation;
      _ready = true;
    });
  }

  Future<void> _refreshAccess() async {
    final access = await _location.access();
    if (mounted) setState(() => _access = access);
  }

  // ---------------------------------------------------------------------------
  // Saving
  // ---------------------------------------------------------------------------

  Future<void> _save() async {
    final home = (_draft?.toLocation()) ?? _saved;
    if (home == null) return;
    await _write(home);
    if (mounted) context.pop(home);
  }

  Future<void> _remove() async {
    await _write(null);
    if (mounted) context.pop();
  }

  Future<void> _write(FallbackLocation? home) async {
    setState(() => _saving = true);
    try {
      final repository = RepositoriesScope.of(context).personalInfo;
      final info = await repository.get();
      await repository.save(info.copyWith(fallbackLocation: home));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  // ---------------------------------------------------------------------------
  // UI
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PageHeader(title: context.l10n.homeAddress),
            Expanded(
              child: _ready
                  ? HomeLocationPicker(
                      initial: _saved,
                      location: _location,
                      onChanged: (draft) => setState(() => _draft = draft),
                    )
                  : const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.colorBrand,
                      ),
                    ),
            ),
            if (_ready) _buildPanel(),
          ],
        ),
      ),
    );
  }

  Widget _buildPanel() {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screen,
        AppSpacing.m,
        AppSpacing.screen,
        AppSpacing.l,
      ),
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.m,
        children: [
          AppButton.text(
            context.l10n.saveHomeAddress,
            size: AppButtonSize.large,
            expanded: true,
            onTap: _saving || (_draft?.resolving ?? false) ? null : _save,
          ),
          if (_saved != null)
            AppButton.text(
              context.l10n.removeHomeAddress,
              variant: AppButtonVariant.soft,
              size: AppButtonSize.small,
              backgroundColor: Colors.transparent,
              foregroundColor: AppColors.secondaryText,
              onTap: _saving ? null : _remove,
            ),
          _AccessRow(access: _access, location: _location),
        ],
      ),
    );
  }
}

/// "Location access: …" with a shortcut to the system settings, like the
/// permission rows in other apps. The app itself never changes it.
class _AccessRow extends StatelessWidget {
  const _AccessRow({required this.access, required this.location});

  final LocationAccess? access;
  final LocationService location;

  @override
  Widget build(BuildContext context) {
    final access = this.access;
    if (access == null) return const SizedBox.shrink();

    final (text, action) = switch (access) {
      LocationAccess.allowed => (context.l10n.accessAllowed, null),
      LocationAccess.notAsked => (context.l10n.accessNotAsked, null),
      LocationAccess.deniedForever => (
        context.l10n.accessBlocked,
        location.openAppSettings,
      ),
      LocationAccess.serviceDisabled => (
        context.l10n.locationOff,
        location.openLocationSettings,
      ),
    };

    return Row(
      spacing: AppSpacing.s,
      children: [
        Expanded(child: Text(text, style: AppTextStyles.caption)),
        if (action != null)
          AppButton.text(
            context.l10n.settings,
            variant: AppButtonVariant.soft,
            size: AppButtonSize.small,
            onTap: action,
          ),
      ],
    );
  }
}
