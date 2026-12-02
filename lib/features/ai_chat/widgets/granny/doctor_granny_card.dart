import 'package:material_ui/material_ui.dart';

import '../../../../core/links/open_link.dart';
import '../../../../core/network/chat_models.dart';
import '../../../../core/theme/granny_theme.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/granny/granny_button.dart';
import '../../../../core/widgets/granny/granny_layout.dart';
import '../../../../core/widgets/granny/granny_tappable.dart';

/// Doctor found by the assistant: the standard card at granny size. Same
/// gradient (dark text is 7.5:1 or more on it), the phone and email are
/// whole tappable rows, underlined, at least 48 high.
class DoctorGrannyCard extends StatelessWidget {
  const DoctorGrannyCard({super.key, required this.doctor});

  final Doctor doctor;

  @override
  Widget build(BuildContext context) {
    final phone = doctor.phone;
    final email = doctor.email;
    final info = doctor.additionalInfo;
    final website = websiteUri(doctor.url);
    final doctorName = doctor.doctorName;
    final hasDoctorName = doctorName != null && doctorName.isNotEmpty;

    return Container(
      padding: const EdgeInsets.all(GrannySizes.gap),
      decoration: BoxDecoration(
        gradient: AppGradients.doctorCard,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: GrannySizes.gapSmall + 4,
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
            _InfoLine(icon: const AppIcon(AppIcons.pin), text: doctor.address),
          if (phone != null && phone.isNotEmpty)
            _InfoLine(
              icon: const AppIcon(AppIcons.phone),
              text: phone,
              semanticLabel: 'Call $phone',
              onTap: () => openLink(context, phoneUri(phone)),
            ),
          if (email != null && email.isNotEmpty)
            _InfoLine(
              icon: const Icon(Icons.mail_outline),
              text: email,
              semanticLabel: 'Write an email to $email',
              onTap: () => openLink(context, emailUri(email)),
            ),
          if (info != null && info.isNotEmpty)
            Text(info, style: GrannyTextStyles.body.copyWith(color: GrannyColors.text)),
          if (website != null) ...[
            GrannyButton(
              label: 'Visit website',
              onTap: () => openLink(context, website),
            ),
            Row(
              spacing: GrannySizes.gapSmall,
              children: [
                const AppIcon(AppIcons.shield, size: 20, color: GrannyColors.actionOnSoft),
                Flexible(
                  child: Text('Source: ${website.host}', style: GrannyTextStyles.meta),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Icon + text line: address, phone, email. A line with [onTap] is a link:
/// underlined (not only colored) and tappable on its whole width.
class _InfoLine extends StatelessWidget {
  const _InfoLine({
    required this.icon,
    required this.text,
    this.onTap,
    this.semanticLabel,
  });

  /// [Icon] or AppIcon, tinted by the line.
  final Widget icon;
  final String text;
  final VoidCallback? onTap;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final isLink = onTap != null;
    final row = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: GrannySizes.gapSmall,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: IconTheme(
            data: const IconThemeData(size: GrannySizes.icon, color: GrannyColors.actionOnSoft),
            child: icon,
          ),
        ),
        Expanded(
          child: Text(
            text,
            style: isLink
                ? GrannyTextStyles.body.copyWith(
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                  )
                : GrannyTextStyles.body,
          ),
        ),
      ],
    );
    if (!isLink) return row;

    return Semantics(
      link: true,
      label: semanticLabel,
      excludeSemantics: semanticLabel != null,
      child: GrannyTappable(
        onTap: onTap,
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: row,
      ),
    );
  }
}
