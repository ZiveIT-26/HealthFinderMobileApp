import 'package:material_ui/material_ui.dart';

import '../../../../core/links/open_link.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/card_tile.dart';
import '../../../../core/widgets/gradient_surface.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../core/widgets/icon_tile.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../ai_chat/data/models/chat_cache.dart';
import '../../data/clinic_info.dart';
import '../../data/clinic_links.dart';

/// Top card: speciality and clinic name, on the gradient of the chat's
/// doctor card, laid out as the medical card hero.
class ClinicHero extends StatelessWidget {
  const ClinicHero({super.key, required this.clinic});

  final CachedClinic clinic;

  @override
  Widget build(BuildContext context) {
    return GradientSurface(
      background: const CardBackground(base: AppGradients.doctorCard),
      padding: const EdgeInsets.all(AppSpacing.l),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.m,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                if (clinic.speciality.isNotEmpty)
                  Text(
                    clinic.speciality.toUpperCase(),
                    // Dark brand: 7:1 on the gradient.
                    style: AppTextStyles.cardKicker.copyWith(color: AppColors.colorPressed),
                  ),
                Semantics(
                  header: true,
                  child: Text(clinic.name, style: AppTextStyles.heroTitle),
                ),
              ],
            ),
          ),
          const ExcludeSemantics(child: IconTile(Icons.medical_services_outlined)),
        ],
      ),
    );
  }
}

/// "Call Clinic" (when there is a phone) and "Directions".
class ClinicActions extends StatelessWidget {
  const ClinicActions({super.key, required this.clinic});

  final CachedClinic clinic;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // The first number, when there are several; all are under Contacts.
    final phone = splitContacts(clinic.phone).firstOrNull;
    return Row(
      spacing: AppSpacing.s,
      children: [
        if (phone != null)
          Expanded(
            child: AppButton.text(
              l10n.clinicCall,
              leading: const Icon(Icons.phone_outlined),
              size: AppButtonSize.large,
              expanded: true,
              onTap: () => openLink(context, phoneUri(phone)),
            ),
          ),
        Expanded(
          child: AppButton.text(
            l10n.clinicDirections,
            leading: const Icon(Icons.directions_outlined),
            variant: AppButtonVariant.soft,
            size: AppButtonSize.large,
            expanded: true,
            onTap: () => openLink(context, directionsUri(clinic.url, clinic.address)),
          ),
        ),
      ],
    );
  }
}

/// Address, phone and email: each row opens the map, the dialer or the mail
/// app, and its value is underlined as a link.
class ClinicContacts extends StatelessWidget {
  const ClinicContacts({super.key, required this.clinic});

  final CachedClinic clinic;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return GroupedCard(children: [
      _LinkTile(
        icon: Icons.location_on_outlined,
        label: l10n.clinicAddress,
        value: clinic.address,
        semanticLabel: l10n.clinicDirectionsTo(clinic.address),
        onTap: () => openLink(context, directionsUri(clinic.url, clinic.address)),
      ),
      for (final phone in splitContacts(clinic.phone))
        _LinkTile(
          icon: Icons.phone_outlined,
          label: l10n.clinicPhone,
          value: phone,
          semanticLabel: l10n.clinicCallNumber(phone),
          onTap: () => openLink(context, phoneUri(phone)),
        ),
      for (final email in splitContacts(clinic.email))
        _LinkTile(
          icon: Icons.mail_outline,
          label: l10n.commonEmail,
          value: email,
          semanticLabel: l10n.clinicWriteEmail(email),
          onTap: () => openLink(context, emailUri(email)),
        ),
    ]);
  }
}

/// A [GroupedCard] row with an icon, a label and a tappable value.
class _LinkTile extends StatelessWidget {
  const _LinkTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.semanticLabel,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      label: semanticLabel,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: GroupedCard.tileMinHeight),
          padding: GroupedCard.tilePadding,
          child: Row(
            spacing: AppSpacing.m,
            children: [
              Icon(icon, size: 20, color: AppColors.colorBrand),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.xxs,
                  children: [
                    Text(label, style: AppTextStyles.body),
                    Text(value, style: AppTextStyles.link),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The details the backend sends with the clinic (opening hours, insurers,
/// distance): one row per part, hour rows in two columns.
class ClinicInfo extends StatelessWidget {
  const ClinicInfo({super.key, required this.parts});

  final List<ClinicInfoPart> parts;

  @override
  Widget build(BuildContext context) {
    return GroupedCard(children: [
      for (final part in parts)
        MergeSemantics(
          child: Container(
            constraints: const BoxConstraints(minHeight: GroupedCard.tileMinHeight),
            padding: GroupedCard.tilePadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.xs,
              children: [
                if (part.label case final label?) Text(label, style: AppTextStyles.label),
                for (final row in part.rows) _InfoRow(row),
              ],
            ),
          ),
        ),
    ]);
  }
}

/// "Po 8:00–14:00" as day and hours: the day keeps its width, the hours
/// take the rest and wrap. Other rows as one value.
class _InfoRow extends StatelessWidget {
  const _InfoRow(this.row);

  final String row;

  @override
  Widget build(BuildContext context) {
    final hours = splitHoursRow(row);
    if (hours == null) return Text(row, style: AppTextStyles.body);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.m,
      children: [
        Text(hours.day, style: AppTextStyles.body),
        Expanded(
          child: Text(hours.hours, textAlign: TextAlign.end, style: AppTextStyles.label),
        ),
      ],
    );
  }
}

/// Where the data comes from: opens the source page.
class ClinicSourceCard extends StatelessWidget {
  const ClinicSourceCard({super.key, required this.source});

  final ClinicSource source;

  @override
  Widget build(BuildContext context) {
    return GroupedCard(children: [
      CardTile(
        title: source.label,
        subtitle: AppLocalizations.of(context).clinicSourceDisclaimer,
        trailing: const Icon(Icons.open_in_new, size: 20, color: AppColors.colorBrand),
        onTap: () => openLink(context, source.uri),
      ),
    ]);
  }
}
