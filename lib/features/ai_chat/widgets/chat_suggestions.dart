import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import 'suggestion_chip.dart';

/// "Try asking" with suggestion chips (Figma: Chat · AI · Welcome).
class ChatSuggestions extends StatelessWidget {
  const ChatSuggestions({super.key, required this.onSelected});

  final ValueChanged<String> onSelected;

  /// Also used by the granny welcome.
  static const suggestions = [
    'Who treats frequent headaches?',
    'Neurologist in Košice',
    'Dentist open today',
    'GP accepting new patients',
    'Pediatrician near me',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screen,
        vertical: AppSpacing.l,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.l,
        children: [
          Text('Try asking', style: AppTextStyles.title),
          Wrap(
            spacing: AppSpacing.s,
            runSpacing: AppSpacing.s,
            children: [
              for (final s in suggestions)
                SuggestionChip(label: s, onTap: () => onSelected(s)),
            ],
          ),
        ],
      ),
    );
  }
}
