import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/theme.dart';

/// Soft purple 36 x 36 microphone button used inside Home input fields.
class VoiceInputButton extends StatelessWidget {
  const VoiceInputButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.control);
    return Material(
      color: AppColors.purpleSoft,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: const SizedBox.square(
          dimension: 36,
          child: Icon(Icons.mic_none_rounded, size: 20, color: AppColors.actionPurple),
        ),
      ),
    );
  }
}
