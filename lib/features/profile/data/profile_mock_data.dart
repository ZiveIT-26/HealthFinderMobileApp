/// Mock profile until the backend is ready.
library;

import 'package:material_ui/material_ui.dart';

import '../../../core/router/app_routes.dart';
import '../../../l10n/app_localizations.dart';

class SettingsItem {
  const SettingsItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.route,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  /// Where the row leads; null while the screen does not exist yet.
  final String? route;
}

class SettingsGroup {
  const SettingsGroup(this.title, this.items);

  final String title;
  final List<SettingsItem> items;
}

/// Menu of the profile screen. The profile data itself comes from the
/// repositories.
abstract final class ProfileMockData {
  static List<SettingsGroup> groups(AppLocalizations l10n) => [
    SettingsGroup(l10n.profileGroupMyHealth, [
      SettingsItem(
        icon: Icons.shield_outlined,
        title: l10n.profileMenuMedicalCardTitle,
        subtitle: l10n.profileMenuMedicalCardSubtitle,
        route: AppRoutes.medicalCard,
      ),
      SettingsItem(
        icon: Icons.block,
        title: l10n.profileMenuMedicationsTitle,
        subtitle: l10n.profileMenuMedicationsSubtitle,
      ),
      SettingsItem(
        icon: Icons.sentiment_satisfied_outlined,
        title: l10n.profileMenuMoodTitle,
        subtitle: l10n.profileMenuMoodSubtitle,
      ),
      SettingsItem(
        icon: Icons.description_outlined,
        title: l10n.profileMenuPreventionTitle,
        subtitle: l10n.profileMenuPreventionSubtitle,
      ),
    ]),
    SettingsGroup(l10n.profileGroupGeneral, [
      SettingsItem(
        icon: Icons.person_outline,
        title: l10n.profileMenuPersonalTitle,
        subtitle: l10n.profileMenuPersonalSubtitle,
        route: AppRoutes.personalInfo,
      ),
      SettingsItem(
        icon: Icons.settings_outlined,
        title: l10n.profileMenuSettingsTitle,
        subtitle: l10n.profileMenuSettingsSubtitle,
        route: AppRoutes.settings,
      ),
    ]),
  ];
}
