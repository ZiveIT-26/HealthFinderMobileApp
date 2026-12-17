import 'package:flutter_test/flutter_test.dart';
import 'package:health_finder/app.dart';
import 'package:health_finder/core/widgets/app_button.dart';
import 'package:health_finder/core/widgets/granny/granny_button.dart';
import 'package:health_finder/features/home/presentation/widgets/home_assistant_composer.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('standard home composer sends a trimmed question', (
    tester,
  ) async {
    final sent = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        home: Scaffold(
          body: HomeAssistantComposer(
            isGrannyMode: false,
            onSend: sent.add,
            onVoiceTap: () {},
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), '  headache  ');
    await tester.pump();
    expect(tester.widget<AppButton>(find.byType(AppButton)).onTap, isNotNull);
    await tester.tap(find.byTooltip('Send'));
    await tester.pump();

    expect(sent, ['headache']);
  });

  testWidgets('granny home composer sends from its large button', (
    tester,
  ) async {
    final sent = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        home: Scaffold(
          body: HomeAssistantComposer(
            isGrannyMode: true,
            onSend: sent.add,
            onVoiceTap: () {},
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'What is a headache?');
    await tester.pump();
    expect(
      tester.widget<GrannyButton>(find.byType(GrannyButton)).onTap,
      isNotNull,
    );
    await tester.tap(find.text('Send question'));
    await tester.pump();

    expect(sent, ['What is a headache?']);
  });
}
