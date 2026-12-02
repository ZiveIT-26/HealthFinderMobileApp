import 'package:material_ui/material_ui.dart';

import '../../../../core/links/open_link.dart';
import '../../../../core/mode/reduced_motion.dart';
import '../../../../core/network/chat_models.dart';
import '../../../../core/theme/granny_theme.dart';
import '../../../../core/widgets/granny/granny_button.dart';
import '../../logic/reply_text.dart';
import 'doctor_granny_card.dart';

/// The user's message: the standard soft purple bubble on the right, with
/// the same radius on every corner and larger text.
class UserGrannyMessage extends StatelessWidget {
  const UserGrannyMessage({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: FractionallySizedBox(
        // Bubbles up to 85% of the width, as the standard 300 of 394.
        widthFactor: 0.85,
        alignment: Alignment.centerRight,
        child: Align(
          alignment: Alignment.centerRight,
          child: Semantics(
            // Who wrote it, for screen readers; on screen the side says it.
            label: 'You said',
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: GrannyColors.soft,
                borderRadius: BorderRadius.circular(GrannySizes.fieldRadius),
              ),
              child: Text(text, style: GrannyTextStyles.body),
            ),
          ),
        ),
      ),
    );
  }
}

/// The assistant's reply without a bubble, as the standard one: text, the
/// location question, doctor cards and the disclaimer.
class AssistantGrannyReply extends StatelessWidget {
  const AssistantGrannyReply({
    super.key,
    required this.text,
    this.doctors = const [],
    this.clinicIds,
    this.isStreaming = false,
    this.location,
    this.locationTextOffset = 0,
    this.awaitingLocation = false,
    this.error,
    this.onRetry,
  });

  final String text;
  final List<Doctor> doctors;

  /// Local ids of [doctors] once the reply is saved; their cards open the
  /// clinic details page. Null until then.
  final List<String>? clinicIds;
  final bool isStreaming;

  /// The assistant's location question (`LocationRequestGrannyCard`).
  final Widget? location;
  final int locationTextOffset;
  final bool awaitingLocation;
  final String? error;

  /// Sends the question again; null hides the button (older replies).
  final VoidCallback? onRetry;

  Iterable<Widget> _paragraphs(String text) =>
      replyParagraphs(text).map((p) => Text(p, style: GrannyTextStyles.body));

  @override
  Widget build(BuildContext context) {
    final location = this.location;
    final parts = splitAtLocation(
      text,
      hasLocation: location != null,
      locationTextOffset: locationTextOffset,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: GrannySizes.gapSmall + 4,
      children: [
        if (text.isEmpty && isStreaming && location == null && error == null)
          const _Writing(),
        ..._paragraphs(parts.before),
        if (location != null) ...[
          location,
          if (isStreaming && !awaitingLocation && parts.after.isEmpty) const _Writing(),
          ..._paragraphs(parts.after),
        ],
        for (final (i, doctor) in doctors.indexed)
          DoctorGrannyCard(doctor: doctor, clinicId: clinicIds?.elementAtOrNull(i)),
        if (error case final error?) _ReplyError(message: error, onRetry: onRetry),
        if (!isStreaming && text.isNotEmpty && error == null)
          Text('Not medical advice. Consult a professional.', style: GrannyTextStyles.meta),
      ],
    );
  }
}

/// The assistant is writing: the standard spinner (hidden when animations
/// are off) and the same in words, also announced by screen readers.
class _Writing extends StatelessWidget {
  const _Writing();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Row(
        spacing: GrannySizes.gapSmall + 4,
        children: [
          if (!context.reduceMotion)
            const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(strokeWidth: 3, color: GrannyColors.action),
            ),
          Flexible(child: Text('Writing…', style: GrannyTextStyles.meta)),
        ],
      ),
    );
  }
}

/// Why the reply failed, as the standard one; the phone numbers are buttons
/// instead of small inline links, so they are easy to tap.
class _ReplyError extends StatelessWidget {
  const _ReplyError({required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: GrannySizes.gapSmall + 4,
      children: [
        Semantics(liveRegion: true, child: Text(message, style: GrannyTextStyles.body)),
        Text('If it’s urgent, call:', style: GrannyTextStyles.body),
        Row(
          spacing: GrannySizes.gapSmall,
          children: [
            for (final (number, name) in const [('112', 'emergency'), ('155', 'ambulance')])
              Expanded(
                child: GrannyButton(
                  label: number,
                  semanticLabel: 'Call $number, $name',
                  icon: const Icon(Icons.phone_outlined),
                  variant: GrannyButtonVariant.soft,
                  onTap: () => openLink(context, phoneUri(number)),
                ),
              ),
          ],
        ),
        if (onRetry != null)
          GrannyButton(
            label: 'Try again',
            variant: GrannyButtonVariant.soft,
            expanded: false,
            onTap: onRetry,
          ),
      ],
    );
  }
}
