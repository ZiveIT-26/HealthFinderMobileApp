import 'package:health_finder/core/theme/app_colors.dart';
import 'package:health_finder/core/theme/app_gradients.dart';
import 'package:health_finder/core/theme/app_spacing.dart';
import 'package:health_finder/core/theme/app_text_styles.dart';
import 'package:health_finder/core/widgets/gradient_surface.dart';
import 'package:health_finder/features/home/data/home_mock_data.dart';
import 'package:health_finder/core/theme/granny_theme.dart';
import 'package:material_ui/material_ui.dart';

import '../widget_header.dart';
import '../../../../../l10n/app_localizations.dart';

/// "Today's medications" for the granny interface: big title, one big
/// progress line and the next dose with a large "mark as taken" circle.
class MedicationsGrannyWidget extends StatefulWidget {
  const MedicationsGrannyWidget({
    super.key,
    required this.data,
    this.onOpen,
    this.onMarkTaken,
  });

  final MedicationsSummary data;

  /// Arrow button: opens the full medications list.
  final VoidCallback? onOpen;

  /// Circle on the dose row: marks the next dose as taken.
  final VoidCallback? onMarkTaken;

  @override
  State<MedicationsGrannyWidget> createState() =>
      _MedicationsGrannyWidgetState();
}

class _MedicationsGrannyWidgetState extends State<MedicationsGrannyWidget> {
  late int _taken = widget.data.taken;
  bool _nextDoseTaken = false;

  @override
  void didUpdateWidget(covariant MedicationsGrannyWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.data != widget.data) {
      _taken = widget.data.taken;
      _nextDoseTaken = false;
    }
  }

  void _markNextDoseTaken() {
    final externalHandler = widget.onMarkTaken;
    if (externalHandler != null) {
      externalHandler();
      return;
    }
    if (_nextDoseTaken || _taken >= widget.data.total) return;

    setState(() {
      _taken++;
      _nextDoseTaken = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return GradientSurface(
      background: AppGradients.medications,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.l,
        vertical: AppSpacing.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.m,
        children: [
          WidgetHeader(
            title: l10n.homeMedsTitleGranny,
            large: true,
            action: WidgetArrowButton(
              color: AppColors.actionGreen,
              large: true,
              tooltip: l10n.homeMedsOpen,
              onTap: widget.onOpen,
            ),
          ),
          _GrannyProgressCard(taken: _taken, total: widget.data.total),
          _GrannyMedicationRow(
            dose: widget.data.next,
            isTaken: _nextDoseTaken,
            onMarkTaken: _taken >= widget.data.total || _nextDoseTaken
                ? null
                : _markNextDoseTaken,
          ),
        ],
      ),
    );
  }
}

class _GrannyProgressCard extends StatelessWidget {
  const _GrannyProgressCard({required this.taken, required this.total});

  final int taken;
  final int total;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.m,
        vertical: AppSpacing.m,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.field),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.s,
        children: [
          Text(
            l10n.homeMedsTaken(taken, total),
            style: AppTextStyles.label.copyWith(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.actionGreen,
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Container(
              height: 12,
              color: AppColors.track,
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: total == 0 ? 0 : (taken / total).clamp(0.0, 1.0),
                heightFactor: 1,
                child: const ColoredBox(color: AppColors.actionGreen),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GrannyMedicationRow extends StatelessWidget {
  const _GrannyMedicationRow({
    required this.dose,
    required this.isTaken,
    this.onMarkTaken,
  });

  final MedicationDose dose;
  final bool isTaken;
  final VoidCallback? onMarkTaken;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      constraints: const BoxConstraints(minHeight: 96),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.m,
        vertical: AppSpacing.m,
      ),
      decoration: BoxDecoration(
        gradient: AppGradients.medicationDue,
        borderRadius: BorderRadius.circular(AppRadius.field),
      ),
      child: Row(
        spacing: AppSpacing.s,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.xxs,
              children: [
                // "12:00  Vitamin D"
                Text.rich(
                  TextSpan(
                    style: AppTextStyles.medication.copyWith(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                    children: [
                      TextSpan(text: dose.time),
                      const TextSpan(text: '  '),
                      TextSpan(text: dose.name),
                    ],
                  ),
                ),
                // "1 tablet · 1000 IU"
                Text(
                  '${dose.amount} · ${dose.dose}',
                  style: AppTextStyles.meta.copyWith(fontSize: 20),
                ),
              ],
            ),
          ),
          Semantics(
            button: onMarkTaken != null,
            enabled: onMarkTaken != null,
            label: isTaken ? l10n.homeMedsDoseTaken : l10n.homeMedsMarkTaken,
            child: Material(
              color: isTaken ? AppColors.actionGreen : AppColors.white,
              shape: CircleBorder(
                side: BorderSide(color: AppColors.colorBrand, width: 2),
              ),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onMarkTaken,
                child: SizedBox.square(
                  dimension: GrannySizes.control,
                  child: isTaken
                      ? const Icon(
                          Icons.check_rounded,
                          size: 36,
                          color: AppColors.white,
                        )
                      : null,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}