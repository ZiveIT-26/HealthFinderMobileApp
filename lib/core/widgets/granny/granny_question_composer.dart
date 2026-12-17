import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../theme/granny_theme.dart';
import '../app_icon.dart';
import 'granny_button.dart';
import 'granny_text_field.dart';

/// The granny question input of Figma "Ask AI · question input": the field
/// on its own line, then the voice button and a wide "Send question".
/// Shared by the granny Home assistant card and the granny chat.
class GrannyQuestionComposer extends StatelessWidget {
  const GrannyQuestionComposer({
    super.key,
    required this.controller,
    required this.onSend,
    required this.onVoiceTap,
    this.enabled = true,
    this.isListening = false,
  });

  final TextEditingController controller;

  /// Gets the trimmed question; the field is cleared after it.
  final ValueChanged<String> onSend;
  final VoidCallback onVoiceTap;

  /// False while a reply is streaming.
  final bool enabled;

  /// Voice input is recording: the hint says so and the button shows Stop.
  final bool isListening;

  void _submit() {
    final text = controller.text.trim();
    if (text.isEmpty || !enabled) return;
    controller.clear();
    onSend(text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: GrannySizes.gapSmall + 4,
      children: [
        GrannyTextField(
          controller: controller,
          label: l10n.coreQuestionLabel,
          showLabel: false,
          hint: isListening ? l10n.coreQuestionListening : l10n.coreQuestionHint,
          enabled: enabled,
          maxLines: 4,
          textInputAction: TextInputAction.send,
          onSubmitted: (_) => _submit(),
        ),
        Row(
          spacing: GrannySizes.gapSmall,
          children: [
            GrannyIconButton(
              icon: isListening ? const Icon(Icons.stop_rounded) : const AppIcon(AppIcons.mic),
              tooltip: isListening ? l10n.coreQuestionStopRecording : l10n.coreQuestionAskByVoice,
              variant: isListening ? GrannyButtonVariant.filled : GrannyButtonVariant.soft,
              size: GrannySizes.control,
              onTap: enabled ? onVoiceTap : null,
            ),
            Expanded(
              child: ValueListenableBuilder<TextEditingValue>(
                valueListenable: controller,
                builder: (context, value, _) => GrannyButton(
                  label: l10n.coreQuestionSend,
                  onTap: enabled && value.text.trim().isNotEmpty ? _submit : null,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
