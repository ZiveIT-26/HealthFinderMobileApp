import 'package:flutter_test/flutter_test.dart';
import 'package:health_finder/app.dart';
import 'package:health_finder/core/formatting/dates.dart';
import 'package:health_finder/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Slovak loads the app and material_ui localizations', (tester) async {
    late BuildContext context;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('sk'),
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (c) {
            context = c;
            return const SizedBox();
          },
        ),
      ),
    );

    expect(AppLocalizations.of(context).commonSave, 'Uložiť');
    // Threw "No MaterialLocalizations found" with the gen-l10n delegate list.
    expect(MaterialLocalizations.of(context).cancelButtonLabel, isNot('Cancel'));
    expect(formatDate(DateTime(1987, 6, 15), 'sk'), '15. 6. 1987');
  });
}
