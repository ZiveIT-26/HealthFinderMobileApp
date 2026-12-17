import 'package:health_finder/core/theme/app_colors.dart';
import 'package:health_finder/core/theme/app_gradients.dart';
import 'package:health_finder/core/theme/app_spacing.dart';
import 'package:health_finder/core/theme/app_text_styles.dart';
import 'package:health_finder/core/widgets/gradient_surface.dart';
import 'package:health_finder/features/home/data/home_mock_data.dart';
import 'package:material_ui/material_ui.dart';

import '../widget_header.dart';
import '../../../../../l10n/app_localizations.dart';

/// "Weather in `city`" for the granny interface: big title, one summary
/// line and large two-column metric tiles.
class WeatherGrannyWidget extends StatelessWidget {
  const WeatherGrannyWidget({super.key, required this.data, this.onOpen});

  final WeatherSummary data;

  /// Arrow button: opens the full weather screen.
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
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
            title: l10n.homeWeatherGrannyTitle(data.city),
            large: true,
            action: WidgetArrowButton(
              color: AppColors.actionBlue,
              large: true,
              tooltip: l10n.homeWeatherOpen,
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
          _RemeasureAfterFontLoad(
            child: Column(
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
          ),
        ],
      ),
    );
  }
}

/// Builds [child] anew each time a font finishes loading.
///
/// Inter (GoogleFonts) arrives after the first layout, and Flutter's
/// RenderParagraph keeps the intrinsic sizes it measured with the fallback
/// font. [IntrinsicHeight] then kept rows sized for the wrong font: they
/// overflowed when a label wraps only in Inter. New render objects measure again.
class _RemeasureAfterFontLoad extends StatefulWidget {
  const _RemeasureAfterFontLoad({required this.child});

  final Widget child;

  @override
  State<_RemeasureAfterFontLoad> createState() => _RemeasureAfterFontLoadState();
}

class _RemeasureAfterFontLoadState extends State<_RemeasureAfterFontLoad> {
  var _fontLoads = 0;

  void _onFontsChanged() => setState(() => _fontLoads++);

  @override
  void initState() {
    super.initState();
    PaintingBinding.instance.systemFonts.addListener(_onFontsChanged);
  }

  @override
  void dispose() {
    PaintingBinding.instance.systemFonts.removeListener(_onFontsChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      KeyedSubtree(key: ValueKey(_fontLoads), child: widget.child);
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
    final l10n = AppLocalizations.of(context);
    final metricLabel = metric.kind.label(l10n);
    return Semantics(
      label: '$metricLabel: ${metric.value}',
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
              metricLabel,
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