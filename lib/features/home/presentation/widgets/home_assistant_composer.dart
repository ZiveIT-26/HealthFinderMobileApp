import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/design_scale.dart';
import '../../../../core/widgets/form_fields.dart';
import '../../../../core/widgets/granny/granny_question_composer.dart';
import 'voice_input_button.dart';
import '../../../../l10n/app_localizations.dart';

/// Shared question input for the standard and granny home assistant cards.
class HomeAssistantComposer extends StatefulWidget {
  const HomeAssistantComposer({
    super.key,
    required this.isGrannyMode,
    required this.onSend,
    required this.onVoiceTap,
  });

  final bool isGrannyMode;
  final ValueChanged<String> onSend;
  final VoidCallback onVoiceTap;

  @override
  State<HomeAssistantComposer> createState() => _HomeAssistantComposerState();
}

class _HomeAssistantComposerState extends State<HomeAssistantComposer> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final question = _controller.text.trim();
    if (question.isEmpty) return;

    _controller.clear();
    widget.onSend(question);
  }

  @override
  Widget build(BuildContext context) => widget.isGrannyMode
      ? _buildGrannyComposer()
      : _buildStandardComposer(AppLocalizations.of(context));

  Widget _buildStandardComposer(AppLocalizations l10n) {
    return Container(
      padding: FieldStyle.actionPadding,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.field),
      ),
      child: Row(
        spacing: AppSpacing.xxs,
        children: [
          Expanded(
            child: UnscaledText(
              child: TextField(
                controller: _controller,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _submit(),
                style: AppTextStyles.body.copyWith(color: AppColors.ink),
                decoration: InputDecoration.collapsed(
                  hintText: l10n.homeAiQuestionHint,
                  hintStyle: AppTextStyles.body,
                ).copyWith(
                  filled: false,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
              ),
            ),
          ),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: _controller,
            builder: (context, value, _) => AppButton.icon(
              const AppIcon(AppIcons.send),
              tooltip: l10n.commonSend,
              size: AppButtonSize.compact,
              onTap: value.text.trim().isEmpty ? null : _submit,
            ),
          ),
          VoiceInputButton(onTap: widget.onVoiceTap),
        ],
      ),
    );
  }

  /// The granny input is shared with the granny chat.
  Widget _buildGrannyComposer() {
    return GrannyQuestionComposer(
      controller: _controller,
      onSend: widget.onSend,
      onVoiceTap: widget.onVoiceTap,
    );
  }
}
