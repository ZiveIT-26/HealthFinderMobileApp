import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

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
    final website = _websiteUri(doctor.url);
    // The backend sends the facility on Google Maps when it has its
    // coordinates, otherwise a register page.
    final isMap = website != null && _isMapLink(website);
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
              onTap: () => _launch(context, Uri(scheme: 'tel', path: phone)),
            ),
          if (email != null && email.isNotEmpty)
            _InfoLine(
              // No mail icon in the Figma set yet.
              icon: const Icon(Icons.mail_outline),
              text: email,
              onTap: () => _launch(context, Uri(scheme: 'mailto', path: email)),
            ),
          if (info != null && info.isNotEmpty)
            Text(info, style: AppTextStyles.chatInfo.copyWith(color: AppColors.secondaryText)),
          if (website != null) ...[
            AppButton.text(
              isMap ? 'Show on map' : 'Visit website',
              leading: isMap ? const AppIcon(AppIcons.pin) : null,
              size: AppButtonSize.compact,
              expanded: true,
              onTap: () => _launch(context, website),
            ),
            // A map is not a source of the data; a register page is.
            if (!isMap) Row(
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

/// A Google Maps link ("https://www.google.com/maps/search/...").
bool _isMapLink(Uri uri) =>
    (uri.host.startsWith('google.') || uri.host.contains('.google.')) &&
    uri.path.startsWith('/maps');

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