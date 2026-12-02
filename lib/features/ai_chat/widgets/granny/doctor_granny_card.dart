import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/links/open_link.dart';
import '../../../../core/network/chat_models.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/granny_theme.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/granny/granny_button.dart';
import '../../../../core/widgets/granny/granny_layout.dart';
import '../../../../core/widgets/granny/granny_link.dart';
import '../../../clinics/data/clinic_info.dart';
import '../../../clinics/data/clinic_links.dart';

/// Doctor found by the assistant: the standard card at granny size. Same
/// gradient (dark text is 7:1 or more on it). The whole card and "View
/// details" open the clinic page; the address, phones, emails and the source
/// are links of their own, at least 48 high.
class DoctorGrannyCard extends StatelessWidget {
  const DoctorGrannyCard({super.key, required this.doctor, this.clinicId});

  final Doctor doctor;

  /// Local id in the chat cache. Null while the reply is not saved yet: the
  /// card does not open the details page then.
  final String? clinicId;

  static const _radius = BorderRadius.all(Radius.circular(AppRadius.card));

  @override
  Widget build(BuildContext context) {
    final phones = splitContacts(doctor.phone);
    final emails = splitContacts(doctor.email);
    // The full details are on the clinic page; the card shows today and
    // the distance, as the standard card.
    final info = parseClinicInfo(doctor.additionalInfo);
    final today = openingToday(info, DateTime.now());
    final distance = distanceOf(info);
    final source = clinicSource(doctor.url);
    final clinicId = this.clinicId;
    final openDetails =
        clinicId == null ? null : () => context.push(AppRoutes.clinicDetails(clinicId));
    final doctorName = doctor.doctorName;
    final hasDoctorName = doctorName != null && doctorName.isNotEmpty;

    final content = Padding(
      padding: const EdgeInsets.all(GrannySizes.gap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: GrannySizes.gapSmall,
        children: [
          MergeSemantics(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: GrannySizes.gapSmall + 4,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    color: GrannyColors.surface,
                    shape: BoxShape.circle,
                  ),
                  child: const AppIcon(
                    AppIcons.doctor,
                    size: GrannySizes.icon,
                    color: GrannyColors.actionOnSoft,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 2,
                    children: [
                      if (doctor.speciality.isNotEmpty)
                        Text(
                          doctor.speciality,
                          style: GrannyTextStyles.meta.copyWith(
                            fontWeight: FontWeight.w600,
                            color: GrannyColors.actionOnSoft,
                          ),
                        ),
                      GrannyHeading(hasDoctorName ? doctorName! : doctor.name),
                      // The place, under the doctor's name.
                      if (hasDoctorName) Text(doctor.name, style: GrannyTextStyles.body),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (doctor.address.isNotEmpty)
            GrannyLinkLine(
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
            GrannyLinkLine(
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
          if (today != null)
            GrannyInfoLine(icon: const AppIcon(AppIcons.clock), text: todayText(today)),
          if (distance != null)
            GrannyInfoLine(icon: const Icon(Icons.near_me_outlined), text: '$distance away'),
          Padding(
            padding: const EdgeInsets.only(top: GrannySizes.gapSmall),
            child: GrannyButton(label: 'View details', onTap: openDetails),
          ),
          if (source != null)
            GrannyLinkLine(
              icon: const AppIcon(AppIcons.shield),
              small: true,
              links: [
                (
                  text: 'Source: ${source.label}',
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
