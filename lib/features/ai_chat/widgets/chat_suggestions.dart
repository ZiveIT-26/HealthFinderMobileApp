import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../l10n/app_localizations.dart';
import 'suggestion_chip.dart';

/// "Try asking" with suggestion chips (Figma: Chat · AI · Welcome).
class ChatSuggestions extends StatelessWidget {
  const ChatSuggestions({super.key, required this.onSelected});

  final ValueChanged<String> onSelected;

  /// Also used by the granny welcome.
  static List<String> suggestions(AppLocalizations l10n) => [
    l10n.chatSuggestionHeadaches,
    l10n.chatSuggestionPediatrician,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screen,
        vertical: AppSpacing.l,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.l,
        children: [
          Text(l10n.chatTryAsking, style: AppTextStyles.title),
          Wrap(
            spacing: AppSpacing.s,
            runSpacing: AppSpacing.s,
            children: [
              for (final s in suggestions(l10n))
                SuggestionChip(label: s, onTap: () => onSelected(s)),
            ],
          ),
        ],
      ),
    );
  }
}
