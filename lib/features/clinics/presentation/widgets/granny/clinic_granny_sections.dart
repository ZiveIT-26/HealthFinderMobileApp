import 'package:material_ui/material_ui.dart';

import '../../../../../core/links/open_link.dart';
import '../../../../../core/theme/granny_theme.dart';
import '../../../../../core/theme/theme.dart';
import '../../../../../core/widgets/app_icon.dart';
import '../../../../../core/widgets/gradient_surface.dart';
import '../../../../../core/widgets/granny/granny_button.dart';
import '../../../../../core/widgets/granny/granny_layout.dart';
import '../../../../../core/widgets/granny/granny_tappable.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../../ai_chat/data/models/chat_cache.dart';
import '../../../data/clinic_info.dart';
import '../../../data/clinic_links.dart';
import '../contact_links.dart';

/// Top card: the standard hero at granny size, with today's hours (open or
/// closed in words) right under the name.
class ClinicGrannyHero extends StatelessWidget {
  const ClinicGrannyHero({super.key, required this.clinic, this.today});

  final CachedClinic clinic;
  final OpeningToday? today;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final today = this.today;
    return GradientSurface(
      background: const CardBackground(base: AppGradients.doctorCard),
      padding: const EdgeInsets.all(GrannySizes.gap),
      child: MergeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            if (clinic.speciality.isNotEmpty)
              Text(
                clinic.speciality,
                style: GrannyTextStyles.label.copyWith(color: GrannyColors.actionOnSoft),
              ),
            GrannyHeading(clinic.name),
            if (today != null)
              Row(
                spacing: GrannySizes.gapSmall,
                children: [
                  const AppIcon(AppIcons.clock, size: GrannySizes.icon, color: GrannyColors.actionOnSoft),
                  Expanded(child: Text(clinicTodayText(l10n, today), style: GrannyTextStyles.body)),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

/// "Call Clinic" and "Directions", side by side as the standard ones; the
/// labels wrap at large text sizes.
class ClinicGrannyActions extends StatelessWidget {
  const ClinicGrannyActions({super.key, required this.clinic});

  final CachedClinic clinic;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // The first number, when there are several; all are under Contacts.
    final phone = splitContacts(clinic.phone).firstOrNull;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: GrannySizes.gapSmall,
      children: [
        if (phone != null)
          Expanded(
            child: GrannyButton(
              label: l10n.clinicCall,
              semanticLabel: l10n.clinicCallClinic(phone),
              icon: const Icon(Icons.phone_outlined),
              onTap: () => openLink(context, phoneUri(phone)),
            ),
          ),
        Expanded(
          child: GrannyButton(
            label: l10n.clinicDirections,
            icon: const Icon(Icons.directions_outlined),
            variant: GrannyButtonVariant.soft,
            onTap: () => openLink(context, directionsUri(clinic.url, clinic.address)),
          ),
        ),
      ],
    );
  }
}

/// Address, phones and emails as links (map, dialer, mail), in an outlined
/// card: the same [ContactLinks] as the doctor card, at granny size.
class ClinicGrannyContacts extends StatelessWidget {
  const ClinicGrannyContacts({super.key, required this.clinic});

  final CachedClinic clinic;

  @override
  Widget build(BuildContext context) {
    return GrannyCard(
      outlined: true,
      padding: const EdgeInsets.symmetric(horizontal: GrannySizes.gap, vertical: 8),
      child: ContactLinks(
        address: clinic.address,
        url: clinic.url,
        phone: clinic.phone,
        email: clinic.email,
      ),
    );
  }
}

/// The details the backend sends (opening hours, insurers, distance): one
/// block per part; hour rows as day and time, the time under the day when
/// the text is too large for one line. Today's row is marked in words.
class ClinicGrannyInfo extends StatelessWidget {
  const ClinicGrannyInfo({super.key, required this.parts, required this.now});

  final List<ClinicInfoPart> parts;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    return GrannyCard(
      outlined: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: GrannySizes.gap,
        children: [
          for (final part in parts)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: GrannySizes.gapSmall,
              children: [
                if (part.label case final label?)
                  Semantics(header: true, child: Text(label, style: GrannyTextStyles.label)),
                for (final row in part.rows) _InfoRow(row, isToday: isTodayRow(row, now)),
              ],
            ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.row, {required this.isToday});

  final String row;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final hours = splitHoursRow(row);
    if (hours == null) return Text(row, style: GrannyTextStyles.body);

    final weight = isToday ? FontWeight.w700 : FontWeight.w400;
    return MergeSemantics(
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: GrannySizes.gap,
        children: [
          Text(
            // "Today" in words: the bold alone would not say it.
            isToday
                ? AppLocalizations.of(context).clinicRowToday(hours.day)
                : hours.day,
            style: GrannyTextStyles.body.copyWith(fontWeight: weight),
          ),
          Text(
            hours.hours,
            style: GrannyTextStyles.body.copyWith(fontWeight: isToday ? FontWeight.w700 : FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

/// Where the data comes from: the whole card opens the source page.
class ClinicGrannySource extends StatelessWidget {
  const ClinicGrannySource({super.key, required this.source});

  final ClinicSource source;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      label: AppLocalizations.of(context).clinicOpenSource(source.label),
      child: GrannyTappable(
        onTap: () => openLink(context, source.uri),
        color: GrannyColors.surface,
        outline: GrannyColors.outline,
        borderRadius: GrannySizes.cardRadius,
        padding: const EdgeInsets.all(GrannySizes.gap),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: GrannySizes.gapSmall + 4,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(source.label, style: GrannyTextStyles.link),
                  Text(
                    AppLocalizations.of(context).clinicSourceDisclaimer,
                    style: GrannyTextStyles.body.copyWith(color: GrannyColors.text),
                  ),
                ],
              ),
            ),
            const Icon(Icons.open_in_new, size: GrannySizes.icon, color: GrannyColors.actionOnSoft),
          ],
        ),
      ),
    );
  }
}
