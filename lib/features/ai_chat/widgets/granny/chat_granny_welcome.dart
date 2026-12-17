import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/granny_theme.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/gradient_surface.dart';
import '../../../../core/widgets/granny/granny_layout.dart';
import '../../../../core/widgets/granny/granny_tappable.dart';
import '../../../../l10n/app_localizations.dart';
import '../chat_suggestions.dart';

/// Empty chat in granny mode: the standard greeting card without the mascot
/// and with one radius on every corner, then "Try asking" chips.
class ChatGrannyWelcome extends StatelessWidget {
  const ChatGrannyWelcome({super.key, required this.onSelected});

  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: GrannySizes.gap,
      children: [
        GradientSurface(
          background: AppGradients.chatWelcome,
          padding: const EdgeInsets.all(GrannySizes.gap),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: GrannySizes.gapSmall + 4,
            children: [
              // Large text: 5.9:1 on the darkest part of the gradient is
              // enough (4.5:1). Small text goes on the white panel below.
              Semantics(
                header: true,
                child: Text.rich(
                  TextSpan(
                    style: GrannyTextStyles.title,
                    children: [
                      TextSpan(text: l10n.chatWelcomeHi),
                      TextSpan(
                        text: l10n.chatGrannyWelcomeIntro,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: GrannyColors.surface,
                  borderRadius: BorderRadius.circular(GrannySizes.fieldRadius),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: GrannySizes.gapSmall,
                  children: [
                    Text(
                      l10n.chatWelcomeBody,
                      style: GrannyTextStyles.body,
                    ),
                    MergeSemantics(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: GrannySizes.gapSmall,
                        children: [
                          const AppIcon(
                            AppIcons.shield,
                            size: GrannySizes.icon,
                            color: GrannyColors.action,
                          ),
                          Expanded(
                            child: Text(
                              l10n.chatWelcomeDisclaimer,
                              style: GrannyTextStyles.meta.copyWith(color: GrannyColors.ink),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: GrannySizes.gapSmall),
          child: GrannyHeading(l10n.chatTryAsking),
        ),
        Wrap(
          spacing: GrannySizes.gapSmall,
          runSpacing: GrannySizes.gapSmall,
          children: [
            for (final suggestion in ChatSuggestions.suggestions(l10n))
              GrannySuggestionChip(label: suggestion, onTap: () => onSelected(suggestion)),
          ],
        ),
      ],
    );
  }
}

/// The standard suggestion chip at granny size: 48 high, 18 px text that
/// wraps, the same gradient (dark text on it is 9:1 or more).
class GrannySuggestionChip extends StatelessWidget {
  const GrannySuggestionChip({super.key, required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  static const _gradient = LinearGradient(
    // 161deg, as the standard chip.
    begin: Alignment(-0.15, -3.19),
    end: Alignment(0.15, 3.19),
    colors: [AppColors.chipGradientStart, AppColors.chipGradientEnd],
  );

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: GrannyTappable(
        onTap: onTap,
        gradient: _gradient,
        borderRadius: GrannySizes.fieldRadius,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: GrannySizes.gapSmall,
          children: [
            const AppIcon(AppIcons.sparkle, size: GrannySizes.icon, color: GrannyColors.actionOnSoft),
            Flexible(child: Text(label, style: GrannyTextStyles.body)),
          ],
        ),
      ),
    );
  }
}
