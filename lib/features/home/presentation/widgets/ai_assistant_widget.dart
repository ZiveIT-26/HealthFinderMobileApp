import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/gradient_surface.dart';
import '../../../ai_chat/models/chat_prompt_request.dart';
import 'home_assistant_composer.dart';
import 'widget_header.dart';
import '../../../../l10n/app_localizations.dart';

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
    final l10n = AppLocalizations.of(context);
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
                        title: l10n.homeAiTitle,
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
                              l10n.homeAiIntro,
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
          HomeAssistantComposer(
            isGrannyMode: false,
            onSend: (question) => context.go(
              AppRoutes.chat,
              extra: ChatPromptRequest(question),
            ),
            onVoiceTap: () => context.go(AppRoutes.chat),
          ),
        ],
      ),
    );
  }
}
