import 'package:material_ui/material_ui.dart';

import '../../../../core/links/open_link.dart';
import '../../../../core/mode/reduced_motion.dart';
import '../../../../core/network/chat_models.dart';
import '../../../../core/theme/granny_theme.dart';
import '../../../../core/widgets/granny/granny_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../logic/reply_text.dart';
import '../doctor_card.dart';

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
            label: AppLocalizations.of(context).chatGrannyYouSaid,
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
    final l10n = AppLocalizations.of(context);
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
          DoctorCard(doctor: doctor, clinicId: clinicIds?.elementAtOrNull(i)),
        // The text of `error` only marks the failure; the app shows its own.
        if (error != null) _ReplyError(onRetry: onRetry),
        if (!isStreaming && text.isNotEmpty && error == null)
          Text(l10n.chatNotMedicalAdvice, style: GrannyTextStyles.meta),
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
          Flexible(child: Text(AppLocalizations.of(context).chatGrannyWriting, style: GrannyTextStyles.meta)),
        ],
      ),
    );
  }
}

/// Why the reply failed, as the standard one; the phone numbers are buttons
/// instead of small inline links, so they are easy to tap.
class _ReplyError extends StatelessWidget {
  const _ReplyError({this.onRetry});

  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: GrannySizes.gapSmall + 4,
      children: [
        Semantics(liveRegion: true, child: Text(l10n.errorGeneric, style: GrannyTextStyles.body)),
        Text(l10n.chatGrannyErrorUrgent, style: GrannyTextStyles.body),
        Row(
          spacing: GrannySizes.gapSmall,
          children: [
            for (final (number, name) in [
              ('112', l10n.chatEmergencyName),
              ('155', l10n.chatAmbulanceName),
            ])
              Expanded(
                child: GrannyButton(
                  label: number,
                  semanticLabel: l10n.chatCallNumberNamed(number, name),
                  icon: const Icon(Icons.phone_outlined),
                  variant: GrannyButtonVariant.soft,
                  onTap: () => openLink(context, phoneUri(number)),
                ),
              ),
          ],
        ),
        if (onRetry != null)
          GrannyButton(
            label: l10n.commonRetry,
            variant: GrannyButtonVariant.soft,
            expanded: false,
            onTap: onRetry,
          ),
      ],
    );
  }
}
