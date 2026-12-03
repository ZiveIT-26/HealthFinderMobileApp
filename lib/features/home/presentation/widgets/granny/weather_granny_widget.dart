import 'package:health_finder/core/theme/app_colors.dart';
import 'package:health_finder/core/theme/app_gradients.dart';
import 'package:health_finder/core/theme/app_spacing.dart';
import 'package:health_finder/core/theme/app_text_styles.dart';
import 'package:health_finder/core/widgets/gradient_surface.dart';
import 'package:health_finder/features/home/data/home_mock_data.dart';
import 'package:material_ui/material_ui.dart';

import '../widget_header.dart';

/// "Weather in `city`" for the granny interface: big title, one summary
/// line and large two-column metric tiles.
class WeatherGrannyWidget extends StatelessWidget {
  const WeatherGrannyWidget({super.key, required this.data, this.onOpen});

  final WeatherSummary data;

  /// Arrow button: opens the full weather screen.
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    // Two tiles per row.
    final rows = [
      for (var i = 0; i < data.metrics.length; i += 2)
        data.metrics.sublist(i, (i + 2).clamp(0, data.metrics.length)),
    ];

    return GradientSurface(
      background: AppGradients.weather,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.l,
        vertical: AppSpacing.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.m,
        children: [
          WidgetHeader(
            title: 'Weather in ${data.city}',
            large: true,
            action: WidgetArrowButton(
              color: AppColors.actionBlue,
              large: true,
              tooltip: 'Open weather',
              onTap: onOpen,
            ),
          ),

          // "15°C · Partly cloudy"
          Text(
            '${data.temperature} · ${data.condition}',
            style: AppTextStyles.body.copyWith(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppColors.actionBlue,
            ),
          ),

          // Metric grid.
          Column(
            spacing: AppSpacing.m,
            children: [
              for (final row in rows)
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: AppSpacing.m,
                    children: [
                      for (final metric in row)
                        Expanded(child: _GrannyMetricTile(metric: metric)),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GrannyMetricTile extends StatelessWidget {
  const _GrannyMetricTile({required this.metric});

  final WeatherMetric metric;

  /// The tone only tints the tile (same mapping as the standard widget).
  Gradient get _background => switch (metric.tone) {
        MetricTone.low => AppGradients.metricLow,
        MetricTone.moderate => AppGradients.metricModerate,
        MetricTone.good || MetricTone.neutral => AppGradients.metricGood,
      };

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '${metric.label}: ${metric.value}',
      excludeSemantics: true,
      child: Container(
        constraints: const BoxConstraints(minHeight: 112),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s,
          vertical: AppSpacing.m,
        ),
        decoration: BoxDecoration(
          gradient: _background,
          borderRadius: BorderRadius.circular(AppRadius.field),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: AppSpacing.xs,
          children: [
            Text(
              metric.label,
              textAlign: TextAlign.center,
              style: AppTextStyles.meta.copyWith(
                fontSize: 20,
                color: AppColors.ink.withValues(alpha: 0.75),
              ),
            ),
            Text(
              metric.value,
              textAlign: TextAlign.center,
              style: AppTextStyles.metric.copyWith(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}