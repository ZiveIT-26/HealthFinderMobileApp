/// How the assistant's reply text is cut into pieces for display. Shared by
/// the standard and the granny reply widgets.
library;

/// The backend streams plain text: blank lines separate paragraphs.
List<String> replyParagraphs(String text) => text
    .split(RegExp(r'\n\s*\n'))
    .map((p) => p.trim())
    .where((p) => p.isNotEmpty)
    .toList();

/// The reply text around the location question: what was written before the
/// question stays above its card, the rest of the answer comes below it.
/// Without a question everything is [before].
({String before, String after}) splitAtLocation(
  String text, {
  required bool hasLocation,
  required int locationTextOffset,
}) {
  final split = hasLocation ? locationTextOffset.clamp(0, text.length) : text.length;
  return (before: text.substring(0, split), after: text.substring(split));
}
