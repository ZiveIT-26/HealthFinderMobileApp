import 'package:health_finder/core/theme/app_colors.dart';
import 'package:health_finder/core/theme/app_gradients.dart';
import 'package:health_finder/core/theme/app_spacing.dart';
import 'package:health_finder/core/theme/app_text_styles.dart';
import 'package:health_finder/core/widgets/app_icon.dart';
import 'package:health_finder/core/widgets/form_fields.dart';
import 'package:health_finder/core/widgets/gradient_surface.dart';
import 'package:health_finder/core/theme/granny_theme.dart';
import 'package:health_finder/core/widgets/granny/granny_button.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:health_finder/features/home/data/home_mock_data.dart';
import 'package:health_finder/features/home/data/mood_repository.dart';
import 'package:health_finder/features/home/logic/mood_controller.dart';
import 'package:material_ui/material_ui.dart';

import '../widget_header.dart';
import '../../../../../l10n/app_localizations.dart';

/// "How do you feel?" for the granny interface: big rows instead of small
/// icons, a large note field and large save / mic buttons.
class MoodGrannyWidget extends StatefulWidget {
  const MoodGrannyWidget({
    super.key,
    this.repository,
    this.onOpen,
    this.onVoiceTap,
  });

  /// Defaults to the in-memory mock until the backend is ready.
  final MoodRepository? repository;

  /// Arrow button: opens the mood history.
  final VoidCallback? onOpen;

  /// Mic button next to "Save".
  final VoidCallback? onVoiceTap;

  @override
  State<MoodGrannyWidget> createState() => _MoodGrannyWidgetState();
}

class _MoodGrannyWidgetState extends State<MoodGrannyWidget> {
  late final MoodController _controller =
      MoodController(widget.repository ?? MockMoodRepository());

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return GradientSurface(
      background: AppGradients.mood,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.l,
        vertical: AppSpacing.card,
      ),
      child: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.m,
          children: [
            WidgetHeader(
              title: l10n.homeMoodGrannyTitle,
              large: true,
              action: WidgetArrowButton(
                color: AppColors.actionPink,
                large: true,
                tooltip: l10n.homeMoodOpenHistory,
                onTap: widget.onOpen,
              ),
            ),

            // One big row per mood.
            for (final mood in Mood.values)
              _GrannyMoodRow(
                mood: mood,
                isSelected: mood == _controller.selected,
                onTap: () => _controller.select(mood),
              ),

            // Note.
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.s,
              children: [
                Text(
                  l10n.homeMoodNoteOptional,
                  style: AppTextStyles.fieldLabel.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                _GrannyNoteInput(onChanged: _controller.updateNote),
              ],
            ),

            // Save + mic.
            _SaveRow(controller: _controller, onVoiceTap: widget.onVoiceTap),
          ],
        ),
      ),
    );
  }
}

class _GrannyMoodRow extends StatelessWidget {
  const _GrannyMoodRow({
    required this.mood,
    required this.isSelected,
    required this.onTap,
  });

  /// Fill of the selected row (Figma yellow). Move it to AppColors if the
  /// design system has a matching token.
  static const _selectedFill = Color(0xFFFFE699);

  final Mood mood;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final radius = BorderRadius.circular(AppRadius.field);

    return Semantics(
      button: true,
      selected: isSelected,
      label: mood.label(l10n),
      child: Material(
        color: isSelected ? _selectedFill : AppColors.white,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 80),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.m,
                vertical: AppSpacing.s,
              ),
              child: Row(
                spacing: AppSpacing.m,
                children: [
                  SvgPicture.asset(
                    isSelected ? mood.selectedAsset : mood.asset,
                    width: 48,
                    height: 48,
                  ),
                  Expanded(
                    child: Text(
                      mood.label(l10n),
                      style: AppTextStyles.label.copyWith(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                  if (isSelected)
                    Text(
                      l10n.homeMoodSelected,
                      style: AppTextStyles.label.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.actionPink,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GrannyNoteInput extends StatelessWidget {
  const _GrannyNoteInput({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textStyle = FieldStyle.value.copyWith(fontSize: 22);

    OutlineInputBorder outline(Color color, double width) => OutlineInputBorder(
          borderRadius: FieldStyle.radius,
          borderSide: BorderSide(color: color, width: width),
        );

    return TextField(
      onChanged: onChanged,
      style: textStyle,
      cursorColor: AppColors.actionPink,
      textInputAction: TextInputAction.done,
      textCapitalization: TextCapitalization.sentences,
      minLines: 1,
      maxLines: 3,
      decoration: InputDecoration(
        hintText: l10n.homeMoodNoteHint,
        hintStyle: textStyle.copyWith(color: AppColors.secondaryText),
        filled: true,
        fillColor: AppColors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.l,
          vertical: AppSpacing.m,
        ),
        border: outline(Colors.transparent, 0),
        enabledBorder: outline(Colors.transparent, 0),
        focusedBorder: outline(AppColors.actionPink, 2),
      ),
    );
  }
}

class _SaveRow extends StatelessWidget {
  const _SaveRow({required this.controller, this.onVoiceTap});

  final MoodController controller;
  final VoidCallback? onVoiceTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final status = controller.status;
    final label = switch (status) {
      MoodSaveStatus.saving => l10n.homeMoodSaving,
      MoodSaveStatus.saved => l10n.homeMoodSaved,
      MoodSaveStatus.error => l10n.commonRetry,
      _ => l10n.commonSave,
    };

    return Row(
      spacing: AppSpacing.m,
      children: [
        Expanded(
          child: GrannyButton(
            label: label,
            variant: GrannyButtonVariant.accent,
            // null = dimmed and disabled until a mood is picked.
            onTap: controller.canSave ? controller.save : null,
          ),
        ),
        // Same height as the button beside it.
        GrannyIconButton(
          icon: const AppIcon(AppIcons.mic),
          tooltip: l10n.homeMoodVoiceNote,
          variant: GrannyButtonVariant.danger,
          size: GrannySizes.control,
          onTap: onVoiceTap,
        ),
      ],
    );
  }
}