import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:health_finder/app.dart';
import 'package:health_finder/features/ai_chat/widgets/chat_composer.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('sends when the keyboard submit action is pressed', (
    tester,
  ) async {
    final sent = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        home: Scaffold(body: ChatComposer(onSend: sent.add)),
      ),
    );

    await tester.enterText(find.byType(TextField), '  Find a clinic  ');
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pump();

    expect(sent, ['Find a clinic']);
  });

  testWidgets('Enter submits while Shift+Enter does not submit', (
    tester,
  ) async {
    final sent = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        home: Scaffold(body: ChatComposer(onSend: sent.add)),
      ),
    );

    await tester.enterText(find.byType(TextField), 'Check this symptom');
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(sent, ['Check this symptom']);

    await tester.enterText(find.byType(TextField), 'Keep editing');
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.pump();

    expect(sent, ['Check this symptom']);
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      'Keep editing',
    );
  });
}
