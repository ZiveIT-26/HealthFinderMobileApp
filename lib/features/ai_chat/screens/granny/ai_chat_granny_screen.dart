import 'package:material_ui/material_ui.dart';

import '../../../../core/mode/reduced_motion.dart';
import '../../../../core/theme/granny_theme.dart';
import '../../../../core/widgets/design_scale.dart';
import '../../logic/ai_chat_screen_logic.dart';
import '../../models/chat_prompt_request.dart';
import '../../widgets/granny/chat_granny_composer.dart';
import '../../widgets/granny/chat_granny_header.dart';
import '../../widgets/granny/chat_granny_messages.dart';
import '../../widgets/granny/chat_granny_welcome.dart';
import '../../widgets/chat_history_drawer.dart';
import '../../widgets/granny/location_request_granny_card.dart';

/// AI chat, granny variant ("Easy view"): the standard layout with larger
/// text and targets, no mascot and no irregular shapes.
/// Same logic as [AiChatScreen] through [AiChatScreenLogic].
class AiChatGrannyScreen extends StatefulWidget {
  const AiChatGrannyScreen({super.key, this.initialPrompt});

  /// A question sent from Home: the chat asks it right away.
  final ChatPromptRequest? initialPrompt;

  @override
  State<AiChatGrannyScreen> createState() => _AiChatGrannyScreenState();
}

class _AiChatGrannyScreenState extends State<AiChatGrannyScreen> with AiChatScreenLogic {
  @override
  ChatPromptRequest? get initialPrompt => widget.initialPrompt;

  void _openHistory() {
    refreshChatHistory();
    showChatHistoryDrawer(
      context,
      chats: savedChats,
      onNewChat: newChat,
      onOpenChat: openChat,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: GrannyColors.canvas,
      child: SafeArea(
        bottom: false,
        // Real text size on the whole screen, with the system font size.
        child: UnscaledText(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ListenableBuilder(
                listenable: chat,
                builder: (context, _) {
                  final location = locationSubtitle();
                  return ChatGrannyHeader(
                    onHistory: _openHistory,
                    onNewChat: newChatOrNull,
                    location: location,
                    onLocationTap: location == null ? null : changeRememberedLocation,
                  );
                },
              ),
              Expanded(
                child: ListenableBuilder(
                  listenable: chat,
                  builder: (context, _) => AnimatedSwitcher(
                    duration: context.motion(const Duration(milliseconds: 300)),
                    child: chat.messages.isEmpty
                        ? _buildWelcome()
                        : KeyedSubtree(
                            key: const ValueKey('messages'),
                            child: _buildMessageList(),
                          ),
                  ),
                ),
              ),
              ListenableBuilder(
                listenable: Listenable.merge([chat, voice]),
                builder: (context, _) => ChatGrannyComposer(
                  controller: input,
                  enabled: !chat.loading,
                  onSend: send,
                  onVoiceTap: toggleVoice,
                  isListening: voice.isListening,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcome() {
    return SizedBox.expand(
      key: const ValueKey('welcome'),
      child: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.fromLTRB(
          GrannySizes.screen,
          GrannySizes.gapSmall,
          GrannySizes.screen,
          GrannySizes.screen,
        ),
        child: ChatGrannyWelcome(onSelected: send),
      ),
    );
  }

  Widget _buildMessageList() {
    final messages = chat.messages;

    return ListView.separated(
      controller: scroll,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.fromLTRB(
        GrannySizes.screen,
        GrannySizes.gapSmall,
        GrannySizes.screen,
        GrannySizes.screen,
      ),
      itemCount: messages.length,
      separatorBuilder: (_, _) => const SizedBox(height: GrannySizes.gap + 8),
      itemBuilder: (context, index) {
        final m = messages[index];
        final isLast = index == messages.length - 1;
        final request = m.locationRequest;

        if (m.isUser) return UserGrannyMessage(text: m.text);
        return AssistantGrannyReply(
          text: m.text,
          doctors: m.doctors,
          clinicIds: m.clinicIds,
          isStreaming: chat.loading && isLast,
          locationTextOffset: request?.textOffset ?? 0,
          awaitingLocation: request?.isOpen ?? false,
          error: m.error,
          // Only the last reply can be asked again.
          onRetry: isLast && !chat.loading ? chat.retry : null,
          location: request == null
              ? null
              : LocationRequestGrannyCard(
                  request: request,
                  homeLabel: home?.label,
                  onCurrent: () => shareCurrentLocation(request),
                  onHome: () => shareHome(request),
                  onSetHome: () => setHomeAndShare(request),
                  onDecline: () => declineLocation(request),
                  onRememberChanged: (value) => chat.setRemember(request, value),
                ),
        );
      },
    );
  }
}
