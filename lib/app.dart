import 'package:material_ui/material_ui.dart';

import 'core/data/repositories.dart';
import 'core/router/app_router.dart';
import 'core/storage/app_preferences.dart';
import 'core/storage/settings_scope.dart';
import 'core/theme/theme.dart';
import 'l10n/gen/app_localizations.dart';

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
        // Rebuilds when the language is changed (welcome or Settings).
        child: ListenableBuilder(
          listenable: widget.preferences,
          builder: (context, _) => MaterialApp.router(
            title: 'Health Finder',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            routerConfig: router,
            // Null follows the phone's language (English when the phone
            // uses one the app does not have).
            locale: widget.preferences.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              // Date picker, dialogs and other built-in widgets.
              ...GlobalMaterialLocalizations.delegates,
            ],
          ),
        ),
      ),
    );
  }
}
