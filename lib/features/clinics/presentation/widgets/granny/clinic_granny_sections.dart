import 'package:material_ui/material_ui.dart';

import '../../../../../core/links/open_link.dart';
import '../../../../../core/theme/granny_theme.dart';
import '../../../../../core/theme/theme.dart';
import '../../../../../core/widgets/app_icon.dart';
import '../../../../../core/widgets/gradient_surface.dart';
import '../../../../../core/widgets/granny/granny_button.dart';
import '../../../../../core/widgets/granny/granny_layout.dart';
import '../../../../../core/widgets/granny/granny_link.dart';
import '../../../../../core/widgets/granny/granny_tappable.dart';
import '../../../../ai_chat/data/models/chat_cache.dart';
import '../../../data/clinic_info.dart';
import '../../../data/clinic_links.dart';

/// Top card: the standard hero at granny size, with today's hours (open or
/// closed in words) right under the name.
class ClinicGrannyHero extends StatelessWidget {
  const ClinicGrannyHero({super.key, required this.clinic, this.today});

  final CachedClinic clinic;
  final OpeningToday? today;

  @override
  Widget build(BuildContext context) {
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
                  Expanded(child: Text(todayText(today), style: GrannyTextStyles.body)),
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
    // The first number, when there are several; all are under Contacts.
    final phone = splitContacts(clinic.phone).firstOrNull;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: GrannySizes.gapSmall,
      children: [
        if (phone != null)
          Expanded(
            child: GrannyButton(
              label: 'Call Clinic',
              semanticLabel: 'Call the clinic, $phone',
              icon: const Icon(Icons.phone_outlined),
              onTap: () => openLink(context, phoneUri(phone)),
            ),
          ),
        Expanded(
          child: GrannyButton(
            label: 'Directions',
            icon: const Icon(Icons.directions_outlined),
            variant: GrannyButtonVariant.soft,
            onTap: () => openLink(context, directionsUri(clinic.url, clinic.address)),
          ),
        ),
      ],
    );
  }
}

/// Address, phones and emails: each one opens the map, the dialer or the
/// mail app; underlined, at least 48 high.
class ClinicGrannyContacts extends StatelessWidget {
  const ClinicGrannyContacts({super.key, required this.clinic});

  final CachedClinic clinic;

  @override
  Widget build(BuildContext context) {
    final phones = splitContacts(clinic.phone);
    final emails = splitContacts(clinic.email);
    return GrannyCard(
      outlined: true,
      padding: const EdgeInsets.symmetric(horizontal: GrannySizes.gap, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GrannyLinkLine(
            icon: const Icon(Icons.location_on_outlined),
            links: [
              (
                text: clinic.address,
                semanticLabel: 'Directions to ${clinic.address}',
                onTap: () => openLink(context, directionsUri(clinic.url, clinic.address)),
              ),
            ],
          ),
          if (phones.isNotEmpty)
            GrannyLinkLine(
              icon: const Icon(Icons.phone_outlined),
              links: [
                for (final phone in phones)
                  (
                    text: phone,
                    semanticLabel: 'Call $phone',
                    onTap: () => openLink(context, phoneUri(phone)),
                  ),
              ],
            ),
          if (emails.isNotEmpty)
            GrannyLinkLine(
              icon: const Icon(Icons.mail_outline),
              links: [
                for (final email in emails)
                  (
                    text: email,
                    semanticLabel: 'Write an email to $email',
                    onTap: () => openLink(context, emailUri(email)),
                  ),
              ],
            ),
        ],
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
    final space = row.indexOf(' ');
    final looksLikeHours = space > 0 && RegExp(r'\d').hasMatch(row.substring(space));
    if (!looksLikeHours) return Text(row, style: GrannyTextStyles.body);

    final weight = isToday ? FontWeight.w700 : FontWeight.w400;
    return MergeSemantics(
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: GrannySizes.gap,
        children: [
          Text(
            // "Today" in words: the bold alone would not say it.
            isToday ? '${row.substring(0, space)} (today)' : row.substring(0, space),
            style: GrannyTextStyles.body.copyWith(fontWeight: weight),
          ),
          Text(
            row.substring(space + 1),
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
      label: 'Open the source: ${source.label}',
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
                    'Opening hours and contacts can change. '
                    'Confirm directly with the clinic.',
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
