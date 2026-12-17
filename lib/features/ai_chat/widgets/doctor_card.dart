import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/mode/mode_variant.dart';
import '../../../core/network/chat_models.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/granny_theme.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/granny/granny_button.dart';
import '../../../core/widgets/surface_card.dart';
import '../../../l10n/app_localizations.dart';
import '../../clinics/data/clinic_info.dart';
import '../../clinics/data/clinic_links.dart';
import '../../clinics/presentation/widgets/contact_links.dart';

/// Doctor-first result card inside the AI chat (Figma "Chat / Doctor card"),
/// in both modes: granny mode only makes it larger.
///
/// The whole card and "View details" open the clinic details page. The
/// address, phones, emails and source are links of their own (map, dialer,
/// mail, source page). Today's hours and the distance come from the
/// clinic's details; all of them are on the clinic page.
class DoctorCard extends StatelessWidget {
  const DoctorCard({super.key, required this.doctor, this.clinicId});

  final Doctor doctor;

  /// Local id in the chat cache. Null while the reply is not saved yet:
  /// the card does not open the details page then.
  final String? clinicId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final granny = context.isGrannyMode;
    final source = clinicSource(doctor.url);
    final clinicId = this.clinicId;
    final openDetails =
        clinicId == null ? null : () => context.push(AppRoutes.clinicDetails(clinicId));

    return SurfaceCard(
      gradient: AppGradients.doctorCard,
      shadow: false,
      padding: EdgeInsets.all(granny ? GrannySizes.gap : AppSpacing.l),
      onTap: openDetails,
      tapHint: l10n.chatDoctorOpensDetails,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.s),
            child: _Heading(doctor: doctor, granny: granny),
          ),
          ContactLinks(
            address: doctor.address,
            url: doctor.url,
            phone: doctor.phone,
            email: doctor.email,
          ),
          ClinicSummaryLines(parts: parseClinicInfo(doctor.additionalInfo)),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.m),
            child: granny
                ? GrannyButton(label: l10n.chatDoctorViewDetails, onTap: openDetails)
                : AppButton.text(
                    l10n.chatDoctorViewDetails,
                    size: AppButtonSize.compact,
                    expanded: true,
                    onTap: openDetails,
                  ),
          ),
          if (source != null) SourceLink(source: source),
        ],
      ),
    );
  }
}

/// Doctor icon, speciality, doctor (or clinic) name and the place.
class _Heading extends StatelessWidget {
  const _Heading({required this.doctor, required this.granny});

  final Doctor doctor;
  final bool granny;

  @override
  Widget build(BuildContext context) {
    final doctorName = doctor.doctorName;
    final hasDoctorName = doctorName != null && doctorName.isNotEmpty;

    // Dark brand for the speciality: 7:1 on the gradient (brand is 5.5:1).
    final speciality = granny
        ? GrannyTextStyles.meta.copyWith(fontWeight: FontWeight.w600, color: GrannyColors.actionOnSoft)
        : AppTextStyles.chatEyebrow.copyWith(color: AppColors.actionPurplePressed);
    final title = granny ? GrannyTextStyles.heading : AppTextStyles.chatCardTitle;
    final place = granny ? GrannyTextStyles.body : AppTextStyles.chatMeta;

    return MergeSemantics(
      child: Row(
        spacing: AppSpacing.m,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.m),
            decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
            child: AppIcon(
              AppIcons.doctor,
              size: granny ? GrannySizes.icon : 20,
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
                    // Capitals with tracking are harder to read when large.
                    granny ? doctor.speciality : doctor.speciality.toUpperCase(),
                    style: speciality,
                  ),
                Semantics(
                  header: true,
                  child: Text(hasDoctorName ? doctorName : doctor.name, style: title),
                ),
                // The place, under the doctor's name.
                if (hasDoctorName) Text(doctor.name, style: place),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
