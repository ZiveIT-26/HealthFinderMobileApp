import 'package:material_ui/material_ui.dart';
import 'package:health_finder/core/network/chat_models.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/app_button.dart';
import '../../../l10n/app_localizations.dart';
import '../logic/reply_text.dart';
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

  static Iterable<Widget> _paragraphs(String text) =>
      replyParagraphs(text).map((p) => Text(p, style: AppTextStyles.chatBody));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final location = this.location;
    final parts = splitAtLocation(
      text,
      hasLocation: location != null,
      locationTextOffset: locationTextOffset,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.m,
      children: [
        // Before the first token arrives
        if (text.isEmpty && isStreaming && location == null && error == null)
          const _TypingIndicator(),
        ..._paragraphs(parts.before),
        if (location != null) ...[
          location,
          // The search continues after the answer.
          if (isStreaming && !awaitingLocation && parts.after.isEmpty)
            const _TypingIndicator(),
          ..._paragraphs(parts.after),
        ],
        for (final (i, doctor) in doctors.indexed)
          DoctorCard(doctor: doctor, clinicId: clinicIds?.elementAtOrNull(i)),
        // The text of `error` only marks the failure; the app shows its own.
        if (error != null) _ReplyError(onRetry: onRetry),
        if (!isStreaming && text.isNotEmpty && error == null)
          Text(
            l10n.chatNotMedicalAdvice,
            style: AppTextStyles.chatFootnote,
          ),
      ],
    );
  }
}

/// Why the reply failed, written like a reply of the assistant (no bubble):
/// the message, emergency numbers to call and a "Try again" button.
class _ReplyError extends StatelessWidget {
  const _ReplyError({this.onRetry});

  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s,
      children: [
        Text(l10n.errorGeneric, style: AppTextStyles.chatBody),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(l10n.chatErrorUrgentPrefix, style: AppTextStyles.chatBody),
            const _CallLink('112'),
            Text(l10n.chatErrorEmergencyMiddle, style: AppTextStyles.chatBody),
            const _CallLink('155'),
            Text(l10n.chatErrorAmbulanceSuffix, style: AppTextStyles.chatBody),
          ],
        ),
        if (onRetry != null)
          AppButton.text(
            l10n.commonRetry,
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
      label: AppLocalizations.of(context).chatCallNumber(number),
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