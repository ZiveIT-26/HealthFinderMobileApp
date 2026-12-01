import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_icon.dart';

/// 36 x 36 microphone button used inside Home input fields: a soft fill
/// with the icon in the card's color (purple on the AI card, pink on the
/// mood card).
class VoiceInputButton extends StatelessWidget {
  const VoiceInputButton({
    super.key,
    this.onTap,
    this.background = AppColors.purpleSoft,
    this.foreground = AppColors.actionPurple,
  });

  final VoidCallback? onTap;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.control);
    return Material(
      color: background,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: SizedBox.square(
          dimension: 36,
          child: AppIcon(AppIcons.mic, size: 20, color: foreground),
        ),
      ),
    );
  }
}
