/// A one-time request to start a chat with a prompt from another screen.
///
/// Instances intentionally use identity equality so sending the same prompt
/// again is still recognized as a new request by the retained chat route.
class ChatPromptRequest {
  ChatPromptRequest(this.prompt);

  final String prompt;
}
