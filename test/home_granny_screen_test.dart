import 'package:flutter_test/flutter_test.dart';
import 'package:health_finder/app.dart';
import 'package:health_finder/features/home/presentation/screens/granny/home_granny_screen.dart';
import 'package:health_finder/features/home/presentation/widgets/widget_header.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('granny home displays its mock-backed sections', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        home: Scaffold(body: HomeGrannyScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('AI Health Assistant'), findsOneWidget);
    expect(find.text("Today's medications"), findsOneWidget);
    expect(find.text('4 of 8 taken'), findsOneWidget);
    expect(find.text('How do you feel?'), findsOneWidget);
    expect(find.text('Weather in Košice'), findsOneWidget);
    expect(find.text('15°C · Partly cloudy'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Mark as taken'));
    await tester.pump();
    expect(find.text('5 of 8 taken'), findsOneWidget);
    expect(find.bySemanticsLabel('Dose marked as taken'), findsOneWidget);

    final headerActions = tester.widgetList<WidgetArrowButton>(
      find.byType(WidgetArrowButton),
    );
    expect(headerActions, hasLength(4));
    expect(headerActions.skip(1).every((button) => button.onTap == null), isTrue);
  });
}
