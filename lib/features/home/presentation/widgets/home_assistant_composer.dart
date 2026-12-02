import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/design_scale.dart';
import '../../../../core/widgets/form_fields.dart';
import 'voice_input_button.dart';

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
      : _buildStandardComposer();

  Widget _buildStandardComposer() {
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
                  hintText: 'Type your health question...',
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
              tooltip: 'Send',
              size: AppButtonSize.compact,
              onTap: value.text.trim().isEmpty ? null : _submit,
            ),
          ),
          VoiceInputButton(onTap: widget.onVoiceTap),
        ],
      ),
    );
  }

  Widget _buildGrannyComposer() {
    final textStyle = FieldStyle.value.copyWith(fontSize: 22);

    OutlineInputBorder outline(Color color, double width) => OutlineInputBorder(
          borderRadius: FieldStyle.radius,
          borderSide: BorderSide(color: color, width: width),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.m,
      children: [
        TextField(
          controller: _controller,
          style: textStyle,
          cursorColor: AppColors.actionPurple,
          textInputAction: TextInputAction.send,
          onSubmitted: (_) => _submit(),
          minLines: 1,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'Type a question...',
            hintStyle: textStyle.copyWith(color: AppColors.secondaryText),
            filled: true,
            fillColor: AppColors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.l,
              vertical: AppSpacing.m,
            ),
            border: outline(Colors.transparent, 0),
            enabledBorder: outline(Colors.transparent, 0),
            focusedBorder: outline(AppColors.actionPurple, 2),
          ),
        ),
        Row(
          spacing: AppSpacing.m,
          children: [
            AppButton.icon(
              const AppIcon(AppIcons.mic),
              tooltip: 'Ask by voice',
              variant: AppButtonVariant.soft,
              size: AppButtonSize.xlarge,
              onTap: widget.onVoiceTap,
            ),
            Expanded(
              child: ValueListenableBuilder<TextEditingValue>(
                valueListenable: _controller,
                builder: (context, value, _) => AppButton.text(
                  'Send question',
                  size: AppButtonSize.xlarge,
                  expanded: true,
                  onTap: value.text.trim().isEmpty ? null : _submit,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
