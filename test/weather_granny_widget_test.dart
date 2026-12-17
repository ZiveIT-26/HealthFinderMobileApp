import 'dart:io';

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:health_finder/app.dart';
import 'package:health_finder/core/theme/app_text_styles.dart';
import 'package:health_finder/features/home/data/home_mock_data.dart';
import 'package:health_finder/features/home/presentation/widgets/granny/weather_granny_widget.dart';
import 'package:health_finder/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// Any real font works: it only has to arrive after the first layout, as Inter does.
final _font = File(
  '${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts/material_fonts/roboto-regular.ttf',
);

void main() {
  testWidgets(
    'granny weather rows are measured again after a font loads',
    (tester) async {
      tester.view.physicalSize = const Size(400, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('sk'),
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: WeatherGrannyWidget(data: HomeMockData.weather),
            ),
          ),
        ),
      );

      // The tile texts switch from the test fallback font to a real one.
      await tester.runAsync(() async {
        final bytes = ByteData.sublistView(await _font.readAsBytes());
        for (final family in {AppTextStyles.meta.fontFamily!, AppTextStyles.metric.fontFamily!}) {
          await (FontLoader(family)..addFont(Future.value(bytes))).load();
        }
      });
      await tester.pump();

      // Each row is exactly as tall as its tallest tile needs (112 at least).
      for (final row in tester.renderObjectList<RenderBox>(find.byType(IntrinsicHeight))) {
        var tallest = 112.0;
        void visit(RenderObject node) {
          if (node is RenderFlex && node.direction == Axis.vertical) {
            var height = node.spacing * (node.childCount - 1) + 24; // + tile padding
            for (var c = node.firstChild; c != null; c = node.childAfter(c)) {
              height += c.size.height;
            }
            if (height > tallest) tallest = height;
          }
          node.visitChildren(visit);
        }

        row.visitChildren(visit);
        expect(row.size.height, tallest);
      }
    },
    skip: !_font.existsSync(),
  );
}
