import 'package:health_finder/core/router/app_routes.dart';
import 'package:health_finder/core/theme/app_colors.dart';
import 'package:health_finder/core/theme/app_gradients.dart';
import 'package:health_finder/core/theme/app_spacing.dart';
import 'package:health_finder/core/widgets/gradient_surface.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../../ai_chat/models/chat_prompt_request.dart';
import '../home_assistant_composer.dart';
import '../widget_header.dart';
import '../../../../../l10n/app_localizations.dart';

/// "AI Health Assistant" for the granny interface: big title, question
/// field, and large mic / send buttons below it.
class AiAssistantGrannyWidget extends StatelessWidget {
  const AiAssistantGrannyWidget({super.key});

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
          WidgetHeader(
            title: l10n.homeAiTitle,
            large: true,
            action: WidgetArrowButton(
              color: AppColors.actionPurple,
              large: true,
              tooltip: l10n.homeAiOpenChat,
              onTap: () => context.go(AppRoutes.chat),
            ),
          ),

          HomeAssistantComposer(
            isGrannyMode: true,
            onSend: (question) =>
                context.go(AppRoutes.chat, extra: ChatPromptRequest(question)),
            onVoiceTap: () => context.go(AppRoutes.chat),
          ),
        ],
      ),
    );
  }
}
