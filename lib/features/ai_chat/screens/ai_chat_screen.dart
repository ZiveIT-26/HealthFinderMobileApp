import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/design_scale.dart';
import '../logic/ai_chat_screen_logic.dart';
import '../models/chat_prompt_request.dart';
import '../widgets/chat_composer.dart';
import '../widgets/chat_header.dart';
import '../widgets/chat_history_drawer.dart';
import '../widgets/chat_messages.dart';
import '../widgets/chat_suggestions.dart';
import '../widgets/chat_welcome.dart';
import '../widgets/location_request_card.dart';
import '../widgets/measure_size.dart';

/// AI chat. The logic is in [AiChatScreenLogic], shared with the granny
/// variant (`AiChatGrannyScreen`); this file is the layout only.
class AiChatScreen extends StatefulWidget {
  const AiChatScreen({super.key, this.initialPrompt});

  /// A question sent from Home: the chat asks it right away.
  final ChatPromptRequest? initialPrompt;

  @override
  State<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends State<AiChatScreen> with AiChatScreenLogic {
  @override
  ChatPromptRequest? get initialPrompt => widget.initialPrompt;

  /// Height of the composer floating over the content; the content gets
  /// this much bottom padding so its end can scroll out from under it.
  double _composerHeight = 66;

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
      color: AppColors.canvas,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            ListenableBuilder(
              listenable: chat,
              builder: (context, _) {
                final location = locationSubtitle();
                return ChatHeader(
                  onNewChat: newChatOrNull,
                  onHistory: _openHistory,
                  location: location,
                  onLocationTap:
                      location == null ? null : changeRememberedLocation,
                );
              },
            ),
            // The composer floats over the content, so the content shows
            // through the space around the field instead of being cut off.
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ListenableBuilder(
                      listenable: chat,
                      builder: (context, _) {
                        final isEmpty = chat.messages.isEmpty;

                        return AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: isEmpty
                              ? _buildWelcome()
                              : KeyedSubtree(
                                  key: const ValueKey('messages'),
                                  child: _buildMessageList(),
                                ),
                        );
                      },
                    ),
                  ),
                  // Rebuilds on chat state and on voice state.
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: MeasureSize(
                      onChange: (size) {
                        if (size.height != _composerHeight) {
                          setState(() => _composerHeight = size.height);
                        }
                      },
                      child: ListenableBuilder(
                        listenable: Listenable.merge([chat, voice]),
                        builder: (context, _) => ChatComposer(
                          controller: input,
                          enabled: !chat.loading,
                          onSend: send,
                          onVoiceTap: toggleVoice,
                          isListening: voice.isListening,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Greeting card + "Try asking" chips. Scrolls if the keyboard shrinks the space.
  Widget _buildWelcome() {
    // Full height, so AnimatedSwitcher (which centers smaller children)
    // keeps the welcome content at the top.
    return SizedBox.expand(
      key: const ValueKey('welcome'),
      child: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: EdgeInsets.only(bottom: _composerHeight),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const ChatGreeting(),
            ChatSuggestions(onSelected: send),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageList() {
    final messages = chat.messages;

    return ListView.separated(
      controller: scroll,
      padding: EdgeInsets.fromLTRB(
        AppSpacing.screen,
        AppSpacing.s,
        AppSpacing.screen,
        AppSpacing.screen + _composerHeight,
      ),
      itemCount: messages.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.l),
      itemBuilder: (context, index) {
        final m = messages[index];
        final isLast = index == messages.length - 1;
        final request = m.locationRequest;

        final Widget item = m.isUser
            ? UserBubble(text: m.text)
            : AssistantReply(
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
                    : LocationRequestCard(
                        request: request,
                        homeLabel: home?.label,
                        onCurrent: () => shareCurrentLocation(request),
                        onHome: () => shareHome(request),
                        onSetHome: () => setHomeAndShare(request),
                        onDecline: () => declineLocation(request),
                        onRememberChanged: (value) =>
                            chat.setRemember(request, value),
                      ),
              );
        // Messages keep their real text size; see [UnscaledText].
        return UnscaledText(child: item);
      },
    );
  }
}
