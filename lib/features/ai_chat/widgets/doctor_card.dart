import 'package:material_ui/material_ui.dart';

import '../../../core/links/open_link.dart';
import '../../../core/network/chat_models.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_icon.dart';

/// Doctor-first result card inside the AI chat (Figma "Chat / Doctor card").
class DoctorCard extends StatelessWidget {
  const DoctorCard({super.key, required this.doctor});

  final Doctor doctor;

  @override
  Widget build(BuildContext context) {
    final phone = doctor.phone;
    final email = doctor.email;
    final info = doctor.additionalInfo;
    final website = websiteUri(doctor.url);
    final hasDoctorName = doctor.doctorName?.isNotEmpty ?? false;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.l),
      decoration: BoxDecoration(
        gradient: AppGradients.doctorCard,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.m,
        children: [
          Row(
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
                      Text(doctor.speciality.toUpperCase(), style: AppTextStyles.chatEyebrow),
                    Text(
                      hasDoctorName ? doctor.doctorName! : doctor.name,
                      style: AppTextStyles.chatCardTitle,
                    ),
                    // The place, smaller, under the doctor's name.
                    if (hasDoctorName) Text(doctor.name, style: AppTextStyles.chatMeta),
                  ],
                ),
              ),
            ],
          ),
          if (doctor.address.isNotEmpty)
            _InfoLine(icon: const AppIcon(AppIcons.pin), text: doctor.address),
          if (phone != null && phone.isNotEmpty)
            _InfoLine(
              icon: const AppIcon(AppIcons.phone),
              text: phone,
              onTap: () => openLink(context, phoneUri(phone)),
            ),
          if (email != null && email.isNotEmpty)
            _InfoLine(
              // No mail icon in the Figma set yet.
              icon: const Icon(Icons.mail_outline),
              text: email,
              onTap: () => openLink(context, emailUri(email)),
            ),
          if (info != null && info.isNotEmpty)
            Text(info, style: AppTextStyles.chatInfo.copyWith(color: AppColors.secondaryText)),
          if (website != null) ...[
            AppButton.text(
              'Visit website',
              size: AppButtonSize.compact,
              expanded: true,
              onTap: () => openLink(context, website),
            ),
            Row(
              spacing: AppSpacing.xs,
              children: [
                const AppIcon(AppIcons.shield, size: 20, color: AppColors.actionPurplePressed),
                Flexible(
                  child: Text(
                    'Source: ${website.host} ↗',
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.chatMeta.copyWith(color: AppColors.actionBlue),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Icon + text line: address, phone, email.
class _InfoLine extends StatelessWidget {
  const _InfoLine({required this.icon, required this.text, this.onTap});

  /// [Icon] or AppIcon, tinted by the line.
  final Widget icon;
  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final row = Row(
      spacing: AppSpacing.s,
      children: [
        IconTheme(
          data: const IconThemeData(size: 20, color: AppColors.actionPurplePressed),
          child: icon,
        ),
        Expanded(child: Text(text, style: AppTextStyles.chatInfo)),
      ],
    );
    return onTap == null ? row : InkWell(onTap: onTap, child: row);
  }
}
