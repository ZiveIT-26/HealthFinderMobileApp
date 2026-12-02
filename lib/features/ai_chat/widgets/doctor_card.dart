import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/links/open_link.dart';
import '../../../core/network/chat_models.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_icon.dart';
import '../../clinics/data/clinic_info.dart';
import '../../clinics/data/clinic_links.dart';

/// Doctor-first result card inside the AI chat (Figma "Chat / Doctor card").
///
/// The whole card opens the clinic details page, as "View details" does.
/// The address, phone, email and source lines are links of their own (map,
/// dialer, mail, source page): underlined and at least 44 high.
class DoctorCard extends StatelessWidget {
  const DoctorCard({super.key, required this.doctor, this.clinicId});

  final Doctor doctor;

  /// Local id in the chat cache. Null while the reply is not saved yet:
  /// the card does not open the details page then.
  final String? clinicId;

  static const _radius = BorderRadius.all(Radius.circular(AppRadius.card));

  @override
  Widget build(BuildContext context) {
    final phones = splitContacts(doctor.phone);
    final emails = splitContacts(doctor.email);
    // The full details (all hours, insurers) are on the clinic page; the
    // card shows only today and the distance, as in Figma.
    final info = parseClinicInfo(doctor.additionalInfo);
    final today = openingToday(info, DateTime.now());
    final distance = distanceOf(info);
    final source = clinicSource(doctor.url);
    final clinicId = this.clinicId;
    final openDetails =
        clinicId == null ? null : () => context.push(AppRoutes.clinicDetails(clinicId));
    final hasDoctorName = doctor.doctorName?.isNotEmpty ?? false;
    final title = hasDoctorName ? doctor.doctorName! : doctor.name;

    final content = Padding(
      padding: const EdgeInsets.all(AppSpacing.l),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.s),
            child: Row(
              spacing: AppSpacing.m,
              children: [
                Container(
                  // Figma: 20 px glyph in a 24 px icon box.
                  padding: const EdgeInsets.all(AppSpacing.m),
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const AppIcon(
                    AppIcons.doctor,
                    size: 20,
                    color: AppColors.actionPurplePressed,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 2,
                    children: [
                      if (doctor.speciality.isNotEmpty)
                        Text(
                          doctor.speciality.toUpperCase(),
                          // Dark brand: 7:1 on the gradient (brand is 5.5:1).
                          style: AppTextStyles.chatEyebrow.copyWith(
                            color: AppColors.actionPurplePressed,
                          ),
                        ),
                      Semantics(
                        header: true,
                        child: Text(title, style: AppTextStyles.chatCardTitle),
                      ),
                      // The place, smaller, under the doctor's name.
                      if (hasDoctorName) Text(doctor.name, style: AppTextStyles.chatMeta),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (doctor.address.isNotEmpty)
            _LinkLine(
              icon: const AppIcon(AppIcons.pin),
              links: [
                (
                  text: doctor.address,
                  semanticLabel: 'Directions to ${doctor.address}',
                  onTap: () => openLink(context, directionsUri(doctor.url, doctor.address)),
                ),
              ],
            ),
          if (phones.isNotEmpty)
            _LinkLine(
              icon: const AppIcon(AppIcons.phone),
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
            _LinkLine(
              // No mail icon in the Figma set yet.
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
          if (today != null)
            _InfoLine(icon: const AppIcon(AppIcons.clock), text: _todayText(today)),
          if (distance != null)
            _InfoLine(icon: const Icon(Icons.near_me_outlined), text: '$distance away'),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.m),
            child: AppButton.text(
              'View details',
              size: AppButtonSize.compact,
              expanded: true,
              onTap: openDetails,
            ),
          ),
          if (source != null)
            _LinkLine(
              icon: const AppIcon(AppIcons.shield),
              small: true,
              links: [
                (
                  text: 'Source: ${source.label} ↗',
                  semanticLabel: 'Open the source: ${source.label}',
                  onTap: () => openLink(context, source.uri),
                ),
              ],
            ),
        ],
      ),
    );

    return Semantics(
      // The whole card is a button too; its links keep their own actions.
      button: openDetails != null,
      hint: openDetails == null ? null : 'Opens the clinic details',
      child: Material(
        type: MaterialType.transparency,
        borderRadius: _radius,
        clipBehavior: Clip.antiAlias,
        child: Ink(
          decoration: const BoxDecoration(
            gradient: AppGradients.doctorCard,
            borderRadius: _radius,
          ),
          child: InkWell(onTap: openDetails, child: content),
        ),
      ),
    );
  }
}

/// "Today 7:30–15:30 · Open now", "Closed today". Open or closed is said in
/// words, not only by a color.
String _todayText(OpeningToday today) {
  final hours = today.hours;
  if (hours == null) return 'Closed today';
  return switch (today.openNow) {
    true => 'Today $hours · Open now',
    false => 'Today $hours · Closed now',
    null => 'Today $hours',
  };
}

/// Icon + plain text (opening hours, distance), as high as a [_LinkLine].
class _InfoLine extends StatelessWidget {
  const _InfoLine({required this.icon, required this.text});

  /// [Icon] or AppIcon, tinted by the line.
  final Widget icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s,
      children: [
        SizedBox(
          height: _LinkLine._minHeight,
          child: IconTheme(
            data: const IconThemeData(size: 20, color: AppColors.actionPurplePressed),
            child: Center(child: icon),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.s),
            child: Text(text, style: AppTextStyles.chatInfo),
          ),
        ),
      ],
    );
  }
}

/// One clickable value of a [_LinkLine].
typedef _Link = ({String text, String semanticLabel, VoidCallback onTap});

/// Icon + underlined values (map, dialer, mail, source); several phones or
/// emails are separate links, one under the other. Each link is at least 36 high
/// (WCAG 2.5.8 asks 24), so it is easy to hit and does not open the card;
/// the lines sit close, as the 20 px lines with 12 px gaps of Figma.
class _LinkLine extends StatelessWidget {
  const _LinkLine({required this.icon, required this.links, this.small = false});

  /// [Icon] or AppIcon, tinted by the line.
  final Widget icon;
  final List<_Link> links;

  /// Meta size, for the source line.
  final bool small;

  static const _minHeight = 36.0;

  @override
  Widget build(BuildContext context) {
    final style = small
        ? AppTextStyles.link.copyWith(fontSize: 12, height: 16 / 12)
        : AppTextStyles.link;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s,
      children: [
        SizedBox(
          height: _minHeight,
          child: IconTheme(
            data: const IconThemeData(size: 20, color: AppColors.actionPurplePressed),
            child: Center(child: icon),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final link in links)
                Semantics(
                  link: true,
                  label: link.semanticLabel,
                  excludeSemantics: true,
                  child: InkWell(
                    onTap: link.onTap,
                    borderRadius: BorderRadius.circular(AppRadius.control),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: _minHeight),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: AppSpacing.s),
                        child: Text(link.text, style: style),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
