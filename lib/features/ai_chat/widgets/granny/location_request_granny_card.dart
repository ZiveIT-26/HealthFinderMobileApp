import 'package:material_ui/material_ui.dart';

import '../../../../core/mode/reduced_motion.dart';
import '../../../../core/network/chat_controller.dart';
import '../../../../core/theme/granny_theme.dart';
import '../../../../core/widgets/app_switch.dart';
import '../../../../core/widgets/granny/granny_button.dart';
import '../../../../core/widgets/granny/granny_layout.dart';
import '../../../../core/widgets/granny/granny_tappable.dart';
import '../location_request_card.dart';

/// The assistant asks where to search, granny variant. Same states and
/// callbacks as [LocationRequestCard]; once answered it shrinks to one line.
class LocationRequestGrannyCard extends StatelessWidget {
  const LocationRequestGrannyCard({
    super.key,
    required this.request,
    required this.homeLabel,
    required this.onCurrent,
    required this.onHome,
    required this.onSetHome,
    required this.onDecline,
    required this.onRememberChanged,
  });

  final LocationRequest request;
  final String? homeLabel;
  final VoidCallback onCurrent;
  final VoidCallback onHome;
  final VoidCallback onSetHome;
  final VoidCallback onDecline;
  final ValueChanged<bool> onRememberChanged;

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: context.motion(const Duration(milliseconds: 250)),
      alignment: Alignment.topCenter,
      child: !request.isOpen
          ? _summary()
          : request.automatic
              ? _progress(context, 'Finding where to search…')
              : _question(context),
    );
  }

  Widget _question(BuildContext context) {
    final busy = request.status == LocationRequestStatus.sending;
    final home = homeLabel;

    return GrannyCard(
      color: GrannyColors.soft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: GrannySizes.gapSmall + 4,
        children: [
          // Icon tile and title, as the standard card.
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: GrannySizes.gapSmall + 4,
            children: [
              Container(
                width: GrannySizes.target,
                height: GrannySizes.target,
                decoration: BoxDecoration(
                  color: GrannyColors.surface,
                  borderRadius: BorderRadius.circular(GrannySizes.fieldRadius),
                ),
                child: const Icon(
                  Icons.location_on_outlined,
                  size: GrannySizes.icon,
                  color: GrannyColors.actionOnSoft,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    const GrannyHeading('Where should I search?'),
                    Text(
                      request.reason ??
                          'Share a location so I can show the nearest doctors first.',
                      style: GrannyTextStyles.body,
                    ),
                  ],
                ),
              ),
            ],
          ),
          GrannyButton(
            label: 'Use my current location',
            icon: const Icon(Icons.my_location),
            onTap: busy ? null : onCurrent,
          ),
          GrannyButton(
            label: home == null ? 'Set my home address' : 'Home · $home',
            icon: const Icon(Icons.home_outlined),
            variant: GrannyButtonVariant.outlined,
            onTap: busy ? null : (home == null ? onSetHome : onHome),
          ),
          _RememberRow(
            value: request.remember,
            onChanged: busy ? null : onRememberChanged,
          ),
          if (busy)
            _progress(context, 'Sending…')
          else
            GrannyButton(
              label: 'Not now',
              // Outlined: a text-only button on the soft card does not look
              // tappable.
              variant: GrannyButtonVariant.outlined,
              onTap: onDecline,
            ),
          Text(
            'Used only in this chat, to sort results by distance. '
            'The assistant sees the town, not the exact point.',
            textAlign: TextAlign.center,
            style: GrannyTextStyles.meta,
          ),
        ],
      ),
    );
  }

  Widget _progress(BuildContext context, String text) {
    return Semantics(
      liveRegion: true,
      child: Row(
        spacing: GrannySizes.gapSmall + 4,
        children: [
          if (!context.reduceMotion)
            const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(strokeWidth: 3, color: GrannyColors.action),
            ),
          Flexible(child: Text(text, style: GrannyTextStyles.body)),
        ],
      ),
    );
  }

  Widget _summary() {
    final (icon, text) = locationRequestSummary(request);
    return MergeSemantics(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: GrannySizes.gapSmall,
        children: [
          Icon(icon, size: GrannySizes.icon, color: GrannyColors.actionOnSoft),
          Expanded(child: Text(text, style: GrannyTextStyles.body)),
        ],
      ),
    );
  }
}

/// "Remember for this chat": the standard row, with the whole row as the
/// target. The switch shows the state by its position, not only its color.
class _RememberRow extends StatelessWidget {
  const _RememberRow({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final onChanged = this.onChanged;
    return MergeSemantics(
      child: GrannyTappable(
        borderRadius: GrannySizes.fieldRadius,
        onTap: onChanged == null ? null : () => onChanged(!value),
        child: Row(
          spacing: GrannySizes.gapSmall,
          children: [
            Expanded(child: Text('Remember for this chat', style: GrannyTextStyles.body)),
            AppSwitch(value: value, onChanged: onChanged),
          ],
        ),
      ),
    );
  }
}
