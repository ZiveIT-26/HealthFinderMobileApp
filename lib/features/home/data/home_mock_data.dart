/// Mock data for the home screen until the backend is ready.
/// Once the API exists, these classes move to models/ and data comes from a repository.
library;

import '../../../l10n/app_localizations.dart';

class MedicationDose {
  const MedicationDose({
    required this.name,
    required this.dose,
    required this.time,
    required this.amount,
  });

  final String name; // Vitamin D
  final String dose; // 1000 IU
  final String time; // 12:00
  final String amount; // 1 tablet
}

class MedicationsSummary {
  const MedicationsSummary({
    required this.taken,
    required this.total,
    required this.next,
    required this.moreCount,
  });

  final int taken;
  final int total;
  final MedicationDose next;
  final int moreCount;
}

enum Mood {
  veryBad('very_bad'),
  bad('bad'),
  okay('okay'),
  good('good'),
  great('great');

  const Mood(this._file);

  final String _file;

  String label(AppLocalizations l10n) => switch (this) {
        Mood.veryBad => l10n.homeMoodVeryBad,
        Mood.bad => l10n.homeMoodBad,
        Mood.okay => l10n.homeMoodOkay,
        Mood.good => l10n.homeMoodGood,
        Mood.great => l10n.homeMoodGreat,
      };

  String get asset => 'assets/mood/$_file.svg';
  String get selectedAsset => 'assets/mood/${_file}_selected.svg';
}

/// The tone decides the metric value color.
enum MetricTone { neutral, low, good, moderate }

enum WeatherMetricKind {
  uvIndex,
  airPressure,
  airQuality,
  pollen,
  heatwaveRisk,
  humidity;

  String label(AppLocalizations l10n) => switch (this) {
        WeatherMetricKind.uvIndex => l10n.homeWeatherUvIndex,
        WeatherMetricKind.airPressure => l10n.homeWeatherAirPressure,
        WeatherMetricKind.airQuality => l10n.homeWeatherAirQuality,
        WeatherMetricKind.pollen => l10n.homeWeatherPollen,
        WeatherMetricKind.heatwaveRisk => l10n.homeWeatherHeatwaveRisk,
        WeatherMetricKind.humidity => l10n.homeWeatherHumidity,
      };
}

class WeatherMetric {
  const WeatherMetric(this.kind, this.value, this.tone);

  final WeatherMetricKind kind;
  final String value;
  final MetricTone tone;
}

class WeatherSummary {
  const WeatherSummary({
    required this.temperature,
    required this.condition,
    required this.city,
    required this.metrics,
  });

  final String temperature;
  final String condition;
  final String city;
  final List<WeatherMetric> metrics;
}

abstract final class HomeMockData {
  static const medications = MedicationsSummary(
    taken: 4,
    total: 8,
    moreCount: 3,
    next: MedicationDose(
      name: 'Vitamin D',
      dose: '1000 IU',
      time: '12:00',
      amount: '1 tablet',
    ),
  );

  static const weather = WeatherSummary(
    temperature: '15°C',
    condition: 'Partly cloudy',
    city: 'Košice',
    metrics: [
      WeatherMetric(WeatherMetricKind.uvIndex, '2 · Low', MetricTone.low),
      WeatherMetric(WeatherMetricKind.airPressure, '1015 hPa', MetricTone.neutral),
      WeatherMetric(WeatherMetricKind.airQuality, 'Good', MetricTone.good),
      WeatherMetric(WeatherMetricKind.pollen, 'Moderate', MetricTone.moderate),
      WeatherMetric(WeatherMetricKind.heatwaveRisk, 'Low', MetricTone.low),
      WeatherMetric(WeatherMetricKind.humidity, '62%', MetricTone.neutral),
    ],
  );
}
