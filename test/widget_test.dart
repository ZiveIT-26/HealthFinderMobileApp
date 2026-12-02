import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:health_finder/core/theme/theme.dart';
import 'package:health_finder/core/widgets/design_scale.dart';

// Temporary test: the counter test was removed together with the counter.
// Screen tests will be added with the screens.
void main() {
  testWidgets('DesignScale handles a zero-sized screen', (tester) async {
    await tester.binding.setSurfaceSize(Size.zero);
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      const MaterialApp(home: DesignScale(child: SizedBox.expand())),
    );

    expect(tester.takeException(), isNull);
    expect(
      find.descendant(
        of: find.byType(DesignScale),
        matching: find.byType(FittedBox),
      ),
      findsNothing,
    );
  });

  testWidgets('DesignScale scales down a narrow screen only', (tester) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));
    Finder fitted() => find.descendant(
          of: find.byType(DesignScale),
          matching: find.byType(FittedBox),
        );

    await tester.binding.setSurfaceSize(const Size(360, 800));
    await tester.pumpWidget(
      const MaterialApp(home: DesignScale(child: SizedBox.expand())),
    );
    expect(fitted(), findsOneWidget);

    await tester.binding.setSurfaceSize(const Size(430, 900));
    await tester.pumpWidget(
      const MaterialApp(home: DesignScale(child: SizedBox.expand())),
    );
    expect(fitted(), findsNothing);
  });

  test('theme tokens are defined', () {
    expect(AppGradients.ai.glows, isNotEmpty);
    expect(AppRadius.card, 24);
  });
}
