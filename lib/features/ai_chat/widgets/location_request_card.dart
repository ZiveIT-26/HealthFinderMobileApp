import 'package:material_ui/material_ui.dart';

import '../../../core/network/chat_controller.dart';
import '../../../core/network/chat_models.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_switch.dart';
import '../../../l10n/app_localizations.dart';

/// The assistant asks where to search: the current position, the home
/// address, or nothing. Once answered, it shrinks to one line.
///
/// With "Remember for this chat" on, the next searches of the chat use the
/// same choice without this card (the position is read again each time);
/// the location line in the chat header changes it.
///
/// Styled like the info cards of the chat in Figma (soft purple, icon tile);
/// the final look is still to be designed.
class LocationRequestCard extends StatelessWidget {
  const LocationRequestCard({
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

  /// The saved home address, or null when none is set.
  final String? homeLabel;

  final VoidCallback onCurrent;
  final VoidCallback onHome;

  /// Opens the home address screen (when [homeLabel] is null).
  final VoidCallback onSetHome;
  final VoidCallback onDecline;
  final ValueChanged<bool> onRememberChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AnimatedSize(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: !request.isOpen
          ? _summary(l10n)
          : request.automatic
              ? _answering(l10n)
              : _question(l10n),
    );
  }

  Widget _question(AppLocalizations l10n) {
    final busy = request.status == LocationRequestStatus.sending;
    final home = homeLabel;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.card),
      decoration: BoxDecoration(
        color: AppColors.colorSoft,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.m,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.m,
            children: [
              const _IconTile(icon: Icons.location_on_outlined),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Text(l10n.chatLocationCardTitle, style: AppTextStyles.label),
                    Text(
                      request.reason ??
                          l10n.chatLocationCardReason,
                      style: AppTextStyles.meta,
                    ),
                  ],
                ),
              ),
            ],
          ),
          AppButton(
            leading: const Icon(Icons.my_location),
            expanded: true,
            onTap: busy ? null : onCurrent,
            child: Text(l10n.chatLocationUseCurrent),
          ),
          AppButton(
            variant: AppButtonVariant.soft,
            backgroundColor: AppColors.white,
            leading: const Icon(Icons.home_outlined),
            expanded: true,
            onTap: busy ? null : (home == null ? onSetHome : onHome),
            child: Text(
              home == null
                  ? l10n.chatLocationSetHome
                  : l10n.chatLocationHomeOption(home),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.chatLocationRemember,
                  style: AppTextStyles.meta,
                ),
              ),
              AppSwitch(
                value: request.remember,
                onChanged: busy ? null : onRememberChanged,
              ),
            ],
          ),
          if (busy)
            const Center(
              child: SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.colorBrand,
                ),
              ),
            )
          else
            AppButton.text(
              l10n.chatLocationNotNow,
              variant: AppButtonVariant.soft,
              size: AppButtonSize.small,
              backgroundColor: Colors.transparent,
              foregroundColor: AppColors.secondaryText,
              onTap: onDecline,
            ),
          Text(
            l10n.chatLocationPrivacyNote,
            textAlign: TextAlign.center,
            style: AppTextStyles.chatFootnote,
          ),
        ],
      ),
    );
  }

  /// Answered with the remembered choice: no question, just progress.
  Widget _answering(AppLocalizations l10n) {
    return Row(
      spacing: AppSpacing.xs,
      children: [
        const SizedBox.square(
          dimension: 14,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppColors.colorBrand,
          ),
        ),
        Expanded(
          child: Text(l10n.chatLocationFinding, style: AppTextStyles.chatMeta),
        ),
      ],
    );
  }

  Widget _summary(AppLocalizations l10n) {
    final (icon, text) = locationRequestSummary(request, l10n);

    return Row(
      spacing: AppSpacing.xs,
      children: [
        Icon(icon, size: 16, color: AppColors.colorBrand),
        Expanded(child: Text(text, style: AppTextStyles.chatMeta)),
      ],
    );
  }
}

class _IconTile extends StatelessWidget {
  const _IconTile({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.field),
      ),
      child: Icon(icon, size: 20, color: AppColors.colorBrand),
    );
  }
}

/// The one line an answered location question shrinks to: icon and text.
/// Also used by the granny card.
(IconData, String) locationRequestSummary(
  LocationRequest request,
  AppLocalizations l10n,
) {
  return switch (request.status) {
    LocationRequestStatus.shared => (
        request.sharedSource == SharedLocationSource.home
            ? Icons.home_outlined
            : Icons.my_location,
        [
          request.sharedSource == SharedLocationSource.home
              ? l10n.chatLocationSearchingHome
              : l10n.chatLocationSearchingCurrent,
          ?request.sharedLabel,
        ].join(' · '),
      ),
    LocationRequestStatus.declined => (
        Icons.location_off_outlined,
        l10n.chatLocationNotShared,
      ),
    _ => (Icons.location_off_outlined, l10n.chatLocationNoneShared),
  };
}
