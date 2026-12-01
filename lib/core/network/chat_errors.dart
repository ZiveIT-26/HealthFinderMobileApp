/// The chat backend answered with a non-2xx status.
class ChatApiException implements Exception {
  const ChatApiException(this.operation, this.statusCode, [this.body = '']);

  /// What was requested, for the debug log, e.g. "Chat".
  final String operation;
  final int statusCode;
  final String body;

  @override
  String toString() => '$operation failed: $statusCode $body';
}

/// The server reported an error inside the answer stream.
class ChatStreamError implements Exception {
  const ChatStreamError(this.message);

  final String message;

  @override
  String toString() => 'Chat stream error: $message';
}

/// Text shown to the user for any failed chat request. Technical details
/// (status, server message) go to the debug log only.
const chatErrorText = 'Oops, something went wrong. Please try again later.';
