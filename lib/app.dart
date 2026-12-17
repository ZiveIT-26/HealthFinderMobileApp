import 'package:material_ui/material_ui.dart';

import 'core/data/repositories.dart';
import 'core/router/app_router.dart';
import 'core/storage/app_preferences.dart';
import 'core/storage/settings_scope.dart';
import 'core/theme/theme.dart';
import 'core/widgets/design_scale.dart';
import 'l10n/app_localizations.dart';

/// The app's localizations; tests use them too. Not
/// AppLocalizations.localizationsDelegates: gen-l10n still lists the old
/// framework Material delegates, which material_ui widgets can't see.
const appLocalizationsDelegates = [
  AppLocalizations.delegate,
  ...GlobalMaterialLocalizations.delegates,
];

class App extends StatefulWidget {
  const App({super.key, required this.preferences, required this.repositories});

  final AppPreferences preferences;
  final Repositories repositories;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  // Created once: the router keeps the navigation state.
  late final router = createAppRouter(
    preferences: widget.preferences,
    currentUser: widget.repositories.currentUser,
  );

  @override
  Widget build(BuildContext context) {
    return RepositoriesScope(
      repositories: widget.repositories,
      child: SettingsScope(
        preferences: widget.preferences,
        // Under SettingsScope, so changing the language rebuilds the app.
        child: Builder(
          builder: (context) => MaterialApp.router(
            title: 'Health Finder',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            routerConfig: router,
            locale: SettingsScope.of(context).locale,
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            // One scale for every screen, dialog and sheet.
            builder: (context, child) => DesignScale(child: child!),
          ),
        ),
      ),
    );
  }
}
