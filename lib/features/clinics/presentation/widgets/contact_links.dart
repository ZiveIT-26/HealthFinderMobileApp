import 'package:material_ui/material_ui.dart';

import '../../../../core/links/open_link.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/link_line.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/clinic_info.dart';
import '../../data/clinic_links.dart';

/// A clinic's address, phones and emails as links (map, dialer, mail), one
/// line each; several phones or emails are separate links. Shared by the
/// doctor cards of the chat and the granny clinic page.
class ContactLinks extends StatelessWidget {
  const ContactLinks({
    super.key,
    required this.address,
    required this.url,
    this.phone,
    this.email,
  });

  final String address;

  /// The clinic's `url` from the backend: its map link, when there is one,
  /// is used for directions.
  final String url;

  /// One or several phones / emails, as the backend sends them.
  final String? phone;
  final String? email;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final phones = splitContacts(phone);
    final emails = splitContacts(email);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (address.isNotEmpty)
          LinkLine(
            icon: const AppIcon(AppIcons.pin),
            links: [
              (
                text: address,
                semanticLabel: l10n.clinicDirectionsTo(address),
                onTap: () => openLink(context, directionsUri(url, address)),
              ),
            ],
          ),
        if (phones.isNotEmpty)
          LinkLine(
            icon: const AppIcon(AppIcons.phone),
            links: [
              for (final phone in phones)
                (
                  text: phone,
                  semanticLabel: l10n.clinicCallNumber(phone),
                  onTap: () => openLink(context, phoneUri(phone)),
                ),
            ],
          ),
        if (emails.isNotEmpty)
          LinkLine(
            // No mail icon in the Figma set yet.
            icon: const Icon(Icons.mail_outline),
            links: [
              for (final email in emails)
                (
                  text: email,
                  semanticLabel: l10n.clinicWriteEmail(email),
                  onTap: () => openLink(context, emailUri(email)),
                ),
            ],
          ),
      ],
    );
  }
}

/// "Today 7:30–15:30 · Open now", "Closed today". Open or closed is said in
/// words, not only by a color.
String clinicTodayText(AppLocalizations l10n, OpeningToday today) {
  final hours = today.hours;
  if (hours == null) return l10n.clinicTodayClosed;
  return switch (today.openNow) {
    true => l10n.clinicTodayOpenNow(hours),
    false => l10n.clinicTodayClosedNow(hours),
    null => l10n.clinicTodayHours(hours),
  };
}

/// Today's opening hours ("Today 7:30–15:30 · Open now") and the distance,
/// from the clinic's details; nothing when the backend sent neither.
class ClinicSummaryLines extends StatelessWidget {
  const ClinicSummaryLines({super.key, required this.parts});

  /// From [parseClinicInfo].
  final List<ClinicInfoPart> parts;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final today = openingToday(parts, DateTime.now());
    final distance = distanceOf(parts);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (today != null) InfoLine(icon: const AppIcon(AppIcons.clock), text: clinicTodayText(l10n, today)),
        if (distance != null) InfoLine(icon: const Icon(Icons.near_me_outlined), text: l10n.clinicDistanceAway(distance)),
      ],
    );
  }
}

/// "Source: e-VÚC registry" as a small link to the source page.
class SourceLink extends StatelessWidget {
  const SourceLink({super.key, required this.source});

  final ClinicSource source;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return LinkLine(
      icon: const AppIcon(AppIcons.shield),
      small: true,
      links: [
        (
          text: l10n.clinicSourceLine(source.label),
          semanticLabel: l10n.clinicOpenSource(source.label),
          onTap: () => openLink(context, source.uri),
        ),
      ],
    );
  }
}
