import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/form_fields.dart';
import '../../../../core/widgets/gradient_surface.dart';
import 'voice_input_button.dart';
import 'widget_header.dart';

/// "AI Health Assistant": intro text, illustration and a question field.
class AiAssistantWidget extends StatelessWidget {
  const AiAssistantWidget({super.key});

  /// Illustration size and its offset from the right edge (Figma).
  static const _imageWidth = 148.0;
  static const _imageHeight = 145.0;
  static const _imageRight = 4.0;

  /// Intro text width and the card's content width in Figma.
  static const _textWidth = 232.0;
  static const _figmaContentWidth = 362.0;

  @override
  Widget build(BuildContext context) {
    return GradientSurface(
      background: AppGradients.ai,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.l,
        vertical: AppSpacing.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.m,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              // The intro text keeps its Figma share of the card width, and
              // shrinks with it on narrower cards so it never covers the
              // illustration.
              final textScale =
                  math.min(1.0, constraints.maxWidth / _figmaContentWidth);
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  // Painted first so the header button stays on top of it.
                  Positioned(
                    top: -17,
                    right: _imageRight,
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
                      SizedBox(
                        width: _textWidth * textScale,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: SizedBox(
                            width: _textWidth,
                            // Line break as in Figma.
                            child: Text(
                              'Ask about symptoms, find clinics,\nor get health information.',
                              style: AppTextStyles.body,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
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
