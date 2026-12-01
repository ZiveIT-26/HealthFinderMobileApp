import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/network/chat_models.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/app_button.dart';

/// Doctor-first result card inside the AI chat (Figma "Chat / Doctor card").
class DoctorCard extends StatelessWidget {
  const DoctorCard({super.key, required this.doctor});

  final Doctor doctor;

  @override
  Widget build(BuildContext context) {
    final phone = doctor.phone;
    final email = doctor.email;
    final info = doctor.additionalInfo;
    final website = _websiteUri(doctor.url);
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
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.medical_services_outlined,
                  size: 24,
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
            _InfoLine(icon: Icons.location_on_outlined, text: doctor.address),
          if (phone != null && phone.isNotEmpty)
            _InfoLine(
              icon: Icons.phone_outlined,
              text: phone,
              onTap: () => _launch(context, Uri(scheme: 'tel', path: phone)),
            ),
          if (email != null && email.isNotEmpty)
            _InfoLine(
              icon: Icons.mail_outline,
              text: email,
              onTap: () => _launch(context, Uri(scheme: 'mailto', path: email)),
            ),
          if (info != null && info.isNotEmpty)
            Text(info, style: AppTextStyles.chatInfo.copyWith(color: AppColors.secondaryText)),
          if (website != null) ...[
            AppButton.text(
              'Visit website',
              size: AppButtonSize.compact,
              expanded: true,
              onTap: () => _launch(context, website),
            ),
            Row(
              spacing: AppSpacing.xs,
              children: [
                const Icon(Icons.shield_outlined, size: 20, color: AppColors.actionPurplePressed),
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

  final IconData icon;
  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final row = Row(
      spacing: AppSpacing.s,
      children: [
        Icon(icon, size: 20, color: AppColors.actionPurplePressed),
        Expanded(child: Text(text, style: AppTextStyles.chatInfo)),
      ],
    );
    return onTap == null ? row : InkWell(onTap: onTap, child: row);
  }
}

/// The backend may send "example.com" without a scheme, which can't be launched.
Uri? _websiteUri(String raw) {
  final value = raw.trim();
  if (value.isEmpty) return null;
  final withScheme = value.startsWith('http') ? value : 'https://$value';
  final uri = Uri.tryParse(withScheme);
  return (uri == null || uri.host.isEmpty) ? null : uri;
}

Future<void> _launch(BuildContext context, Uri uri) async {
  var ok = false;
  try {
    ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {}

  if (!ok && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Could not open this link')),
    );
  }
}