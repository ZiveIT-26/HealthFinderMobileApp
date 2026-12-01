import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/form_fields.dart';
import 'home_card.dart';
import 'voice_input_button.dart';
import 'widget_header.dart';

/// "AI Health Assistant": intro text, illustration and a question field.
class AiAssistantWidget extends StatelessWidget {
  const AiAssistantWidget({super.key});

  /// Illustration size and offset (Figma "Home · 90%" ÷ 0.9).
  static const _imageWidth = 160.0;
  static const _imageHeight = 157.0;
  static const _imageTop = -16.0;

  /// Intro text width limit (Figma: 251 at 90%).
  static const _textMaxWidth = 279.0;

  @override
  Widget build(BuildContext context) {
    return HomeCard(
      background: AppGradients.ai,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.m,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              // Painted first so the header button stays on top of it.
              Positioned(
                top: _imageTop,
                right: 0,
                width: _imageWidth,
                height: _imageHeight,
                child: Image.asset(
                  'assets/illustrations/ai_assistant.png',
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.medium,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.xxs,
                children: [
                  WidgetHeader(
                    title: 'AI Health Assistant',
                    // Switches to the Chat tab (bottom navigation updates too).
                    action: WidgetArrowButton(
                      color: AppColors.actionPurple,
                      onTap: () => context.go(AppRoutes.chat),
                    ),
                  ),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: _textMaxWidth),
                    // Line break as in Figma.
                    child: Text(
                      'Ask about symptoms, find clinics,\nor get health information.',
                      style: AppTextStyles.body,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const _QuestionField(),
        ],
      ),
    );
  }
}

class _QuestionField extends StatelessWidget {
  const _QuestionField();

  @override
  Widget build(BuildContext context) {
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
            child: Text('Type your health question...', style: AppTextStyles.body),
          ),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.actionPurple,
              borderRadius: BorderRadius.circular(AppRadius.control),
            ),
            child: const AppIcon(
              AppIcons.send,
              size: 20,
              color: AppColors.textOnAction,
            ),
          ),
          VoiceInputButton(onTap: () => context.go(AppRoutes.chat)),
        ],
      ),
    );
  }
}
