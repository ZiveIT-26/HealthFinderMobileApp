import 'package:flutter_test/flutter_test.dart';
import 'package:health_finder/core/widgets/fit_to_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('renders its child when the layout is bounded', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SizedBox(
          width: 200,
          height: 100,
          child: FitToScreen(
            designSize: const Size(100, 50),
            child: const Text('Fits'),
          ),
        ),
      ),
    );

    expect(find.text('Fits'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('returns an empty layout when height is unbounded', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SingleChildScrollView(
          child: FitToScreen(
            designSize: const Size(100, 50),
            child: const Text('Does not fit'),
          ),
        ),
      ),
    );

    expect(find.text('Does not fit'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('returns an empty layout when width is unbounded', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SizedBox(
          height: 100,
          child: Row(
            children: [
              FitToScreen(
                designSize: const Size(100, 50),
                child: const Text('Does not fit'),
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Does not fit'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
