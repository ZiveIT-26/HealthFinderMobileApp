import 'package:material_ui/material_ui.dart';
import 'package:health_finder/core/network/chat_models.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/app_button.dart';
import 'doctor_card.dart';

/// User message: soft purple bubble aligned to the right.
class UserBubble extends StatelessWidget {
  const UserBubble({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: ConstrainedBox(
        // Figma: text up to 272 wide plus 14 px padding on each side.
        constraints: const BoxConstraints(maxWidth: 300),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.card, vertical: 10),
          decoration: const BoxDecoration(
            color: AppColors.purpleSoft,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(AppRadius.field),
              topRight: Radius.circular(AppRadius.field),
              bottomLeft: Radius.circular(AppRadius.field),
              bottomRight: Radius.circular(4),
            ),
          ),
          child: Text(text, style: AppTextStyles.chatUserBody),
        ),
      ),
    );
  }
}

/// Assistant reply without a bubble (as in Figma): streamed text, doctor
/// cards and a disclaimer.
class AssistantReply extends StatelessWidget {
  const AssistantReply({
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

  /// The assistant's location question (`LocationRequestCard`), if it asked.
  final Widget? location;

  /// Where [location] goes in [text]: the text written before the question
  /// stays above the card, the rest of the answer comes below it.
  final int locationTextOffset;

  /// The question in [location] is still open: the reply waits for the user.
  final bool awaitingLocation;

  /// Shown when the reply failed, under what did arrive.
  final String? error;

  /// Sends the question again; null hides the button (older replies).
  final VoidCallback? onRetry;

  /// The backend streams plain text, so split on blank lines into paragraphs.
  static Iterable<Widget> _paragraphs(String text) => text
      .split(RegExp(r'\n\s*\n'))
      .map((p) => p.trim())
      .where((p) => p.isNotEmpty)
      .map((p) => Text(p, style: AppTextStyles.chatBody));

  @override
  Widget build(BuildContext context) {
    final location = this.location;
    final split = location == null
        ? text.length
        : locationTextOffset.clamp(0, text.length);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.m,
      children: [
        // Before the first token arrives
        if (text.isEmpty && isStreaming && location == null && error == null)
          const _TypingIndicator(),
        ..._paragraphs(text.substring(0, split)),
        if (location != null) ...[
          location,
          // The search continues after the answer.
          if (isStreaming && !awaitingLocation && split == text.length)
            const _TypingIndicator(),
          ..._paragraphs(text.substring(split)),
        ],
        for (final (i, doctor) in doctors.indexed)
          DoctorCard(doctor: doctor, clinicId: clinicIds?.elementAtOrNull(i)),
        if (error case final error?) _ReplyError(message: error, onRetry: onRetry),
        if (!isStreaming && text.isNotEmpty && error == null)
          Text(
            'Not medical advice. Consult a professional.',
            style: AppTextStyles.chatFootnote,
          ),
      ],
    );
  }
}

/// Why the reply failed, written like a reply of the assistant (no bubble):
/// the message, emergency numbers to call and a "Try again" button.
class _ReplyError extends StatelessWidget {
  const _ReplyError({required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s,
      children: [
        Text(message, style: AppTextStyles.chatBody),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text("If it's urgent, call ", style: AppTextStyles.chatBody),
            const _CallLink('112'),
            Text(' (emergency) or ', style: AppTextStyles.chatBody),
            const _CallLink('155'),
            Text(' (ambulance).', style: AppTextStyles.chatBody),
          ],
        ),
        if (onRetry != null)
          AppButton.text(
            'Try again',
            variant: AppButtonVariant.soft,
            size: AppButtonSize.compact,
            onTap: onRetry,
          ),
      ],
    );
  }
}

/// Phone number that opens the dialer.
class _CallLink extends StatelessWidget {
  const _CallLink(this.number);

  final String number;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      label: 'Call $number',
      excludeSemantics: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(4),
        onTap: () => launchUrl(Uri(scheme: 'tel', path: number)),
        child: Text(
          number,
          style: AppTextStyles.chatBody.copyWith(
            color: AppColors.chatLink,
            fontWeight: FontWeight.w600,
            decoration: TextDecoration.underline,
            decorationColor: AppColors.chatLink,
          ),
        ),
      ),
    );
  }
}

class _TypingIndicator extends StatelessWidget {
  const _TypingIndicator();

  @override
  Widget build(BuildContext context) {
    return const Align(
      alignment: Alignment.centerLeft,
      child: SizedBox(
        width: 18,
        height: 18,
        child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.actionPurple),
      ),
    );
  }
}