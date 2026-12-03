import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/granny_theme.dart';
import '../../../../core/widgets/granny/granny_question_composer.dart';

/// Granny chat composer: the shared [GrannyQuestionComposer] (as on the
/// granny Home) docked under the messages, not floating over them.
class ChatGrannyComposer extends StatelessWidget {
  const ChatGrannyComposer({
    super.key,
    required this.controller,
    required this.onSend,
    required this.onVoiceTap,
    this.enabled = true,
    this.isListening = false,
  });

  final TextEditingController controller;
  final ValueChanged<String> onSend;
  final VoidCallback onVoiceTap;

  /// False while a reply is streaming.
  final bool enabled;
  final bool isListening;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: GrannyColors.surface,
        border: Border(top: BorderSide(color: GrannyColors.outline, width: 1)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(GrannySizes.screen),
        child: GrannyQuestionComposer(
          controller: controller,
          onSend: onSend,
          onVoiceTap: onVoiceTap,
          enabled: enabled,
          isListening: isListening,
        ),
      ),
    );
  }
}
