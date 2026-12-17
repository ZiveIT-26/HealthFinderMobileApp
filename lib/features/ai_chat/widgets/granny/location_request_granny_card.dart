import 'package:material_ui/material_ui.dart';

import '../../../../core/mode/reduced_motion.dart';
import '../../../../core/network/chat_controller.dart';
import '../../../../core/theme/granny_theme.dart';
import '../../../../core/widgets/app_switch.dart';
import '../../../../core/widgets/granny/granny_button.dart';
import '../../../../core/widgets/granny/granny_layout.dart';
import '../../../../core/widgets/granny/granny_tappable.dart';
import '../../../../l10n/app_localizations.dart';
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
    final l10n = AppLocalizations.of(context);
    return AnimatedSize(
      duration: context.motion(const Duration(milliseconds: 250)),
      alignment: Alignment.topCenter,
      child: !request.isOpen
          ? _summary(l10n)
          : request.automatic
              ? _progress(context, l10n.chatLocationFinding)
              : _question(context, l10n),
    );
  }

  Widget _question(BuildContext context, AppLocalizations l10n) {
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
                    GrannyHeading(l10n.chatLocationCardTitle),
                    Text(
                      request.reason ??
                          l10n.chatLocationCardReason,
                      style: GrannyTextStyles.body,
                    ),
                  ],
                ),
              ),
            ],
          ),
          GrannyButton(
            label: l10n.chatLocationUseCurrent,
            icon: const Icon(Icons.my_location),
            onTap: busy ? null : onCurrent,
          ),
          GrannyButton(
            label: home == null
                ? l10n.chatLocationSetHome
                : l10n.chatLocationHomeOption(home),
            icon: const Icon(Icons.home_outlined),
            variant: GrannyButtonVariant.outlined,
            onTap: busy ? null : (home == null ? onSetHome : onHome),
          ),
          _RememberRow(
            value: request.remember,
            onChanged: busy ? null : onRememberChanged,
          ),
          if (busy)
            _progress(context, l10n.chatLocationSending)
          else
            GrannyButton(
              label: l10n.chatLocationNotNow,
              variant: GrannyButtonVariant.text,
              onTap: onDecline,
            ),
          Text(
            l10n.chatLocationPrivacyNote,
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

  Widget _summary(AppLocalizations l10n) {
    final (icon, text) = locationRequestSummary(request, l10n);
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
            Expanded(
              child: Text(
                AppLocalizations.of(context).chatLocationRemember,
                style: GrannyTextStyles.body,
              ),
            ),
            AppSwitch(value: value, onChanged: onChanged),
          ],
        ),
      ),
    );
  }
}
