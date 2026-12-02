import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/granny_theme.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/granny/granny_button.dart';
import '../../../../core/widgets/granny/granny_text_field.dart';

/// Granny composer, as the Home "AI health" widget in Figma: the field on
/// its own line, then the voice button and a wide "Send question" button.
/// Docked under the messages (not floating over them).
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

  void _submit() {
    final text = controller.text.trim();
    if (text.isEmpty || !enabled) return;
    onSend(text);
    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: GrannyColors.surface,
        border: Border(top: BorderSide(color: GrannyColors.outline, width: 1)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(GrannySizes.screen),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: GrannySizes.gapSmall + 4,
          children: [
            // While recording the hint says so, and the button shows Stop.
            GrannyTextField(
              controller: controller,
              label: 'Your question',
              showLabel: false,
              hint: isListening ? 'Listening…' : 'Type a question…',
              enabled: enabled,
              maxLines: 4,
            ),
            Row(
              spacing: GrannySizes.gapSmall,
              children: [
                GrannyIconButton(
                  icon: isListening ? const Icon(Icons.stop_rounded) : const AppIcon(AppIcons.mic),
                  tooltip: isListening ? 'Stop recording' : 'Speak your question',
                  variant: isListening ? GrannyButtonVariant.filled : GrannyButtonVariant.soft,
                  size: GrannySizes.control,
                  onTap: enabled ? onVoiceTap : null,
                ),
                Expanded(
                  child: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: controller,
                    builder: (context, value, _) => GrannyButton(
                      label: 'Send question',
                      onTap: enabled && value.text.trim().isNotEmpty ? _submit : null,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
