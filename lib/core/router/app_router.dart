import 'package:health_finder/features/home/presentation/screens/granny/home_granny_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../auth/auth_controller.dart';
import '../mode/mode_variant.dart';
import '../session/current_user.dart';
import '../storage/app_preferences.dart';
import '../storage/settings_scope.dart';
import '../../features/ai_chat/screens/ai_chat_screen.dart';
import '../../features/ai_chat/models/chat_prompt_request.dart';
import '../../features/ai_chat/screens/granny/ai_chat_granny_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/clinics/presentation/screens/clinic_details_screen.dart';
import '../../features/clinics/presentation/screens/granny/clinic_details_granny_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/medical_card/presentation/screens/medical_card_screen.dart';
import '../../features/onboarding/data/onboarding_progress.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/profile/presentation/screens/home_location_screen.dart';
import '../../features/profile/presentation/screens/personal_info_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/profile/presentation/screens/settings_screen.dart';
import '../../features/registration/intro_screen.dart';
import '../../features/registration/language_picker.dart';
import '../../features/registration/welcome_screen.dart';
import 'app_routes.dart';
import 'app_shell.dart';

// Every screen goes through ModeVariant: its Granny mode variant is added
// there (docs/granny-mode.md). The login stays the same in both modes.

/// Root navigator. Routes with parentNavigatorKey: _rootKey
/// open above the bottom navigation (without it).
final _rootKey = GlobalKey<NavigatorState>();

/// The app's routes. Where a launch starts:
///
/// - first launch on the device: language ([AppRoutes.welcome]), the
///   welcome screen ([AppRoutes.intro]), then sign-in;
/// - signed out later: sign-in;
/// - signed in, setup not finished or postponed: the onboarding, at the
///   first step not answered yet (docs/onboarding.md);
/// - otherwise Home.
GoRouter createAppRouter({
  required AppPreferences preferences,
  required CurrentUser currentUser,
}) => GoRouter(
  navigatorKey: _rootKey,
  initialLocation: AppRoutes.home,
  // Re-run redirect on sign-in, sign-out and onboarding progress.
  refreshListenable: Listenable.merge([authController, preferences]),
  redirect: (context, state) {
    final location = state.matchedLocation;
    final onLogin = location == AppRoutes.login;
    final onWelcome =
        location == AppRoutes.welcome || location == AppRoutes.intro;
    if (!authController.isSignedIn) {
      if (onLogin || onWelcome) return null;
      return preferences.welcomeSeen ? AppRoutes.login : AppRoutes.welcome;
    }
    final userId = currentUser.userId;
    if (userId == null) return null;
    final settled = OnboardingStore(preferences).of(userId).settled;
    if (!settled) {
      return location == AppRoutes.onboarding ? null : AppRoutes.onboarding;
    }
    // ...settled: the welcome screens are not shown to a signed-in user.
    if (onLogin || onWelcome) return AppRoutes.home;
    return null;
  },
  routes: [
    GoRoute(
      path: AppRoutes.welcome,
      builder: (context, state) => WelcomeScreen(
        onLanguageSelected: (locale) async {
          // The device language is kept as "follow the system".
          final system = systemLanguage();
          await SettingsScope.read(context).setLocale(
            locale.languageCode == system.languageCode ? null : locale,
          );
          if (context.mounted) context.go(AppRoutes.intro);
        },
      ),
    ),
    GoRoute(
      path: AppRoutes.intro,
      builder: (context, state) => const IntroScreen(),
    ),
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const LoginScreen(),
    ),
    // `?resume=1`: opened again from Home, to finish skipped steps.
    GoRoute(
      path: AppRoutes.onboarding,
      builder: (context, state) =>
          OnboardingScreen(resume: state.uri.queryParameters['resume'] == '1'),
    ),
    // Above the tabs (no bottom navigation).
    GoRoute(
      path: AppRoutes.homeLocation,
      builder: (context, state) => ModeVariant(
        standard: (_) => const HomeLocationScreen(),
      ),
    ),
    // Three tabs with bottom navigation. Each tab keeps its own state.
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.home,
              builder: (context, state) => ModeVariant(
                standard: (_) => const HomeScreen(),
                granny: (_) => const HomeGrannyScreen(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.chat,
              builder: (context, state) {
                // A question sent from Home, in both modes.
                final extra = state.extra;
                final prompt = extra is ChatPromptRequest ? extra : null;
                return ModeVariant(
                  standard: (_) => AiChatScreen(initialPrompt: prompt),
                  granny: (_) => AiChatGrannyScreen(initialPrompt: prompt),
                );
              },
              routes: [
                GoRoute(
                  path: 'clinic/:clinicId',
                  parentNavigatorKey: _rootKey,
                  builder: (context, state) => ModeVariant(
                    standard: (_) => ClinicDetailsScreen(
                      clinicId: state.pathParameters['clinicId']!,
                    ),
                    granny: (_) => ClinicDetailsGrannyScreen(
                      clinicId: state.pathParameters['clinicId']!,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.profile,
              builder: (context, state) => ModeVariant(
                standard: (_) => const ProfileScreen(),
              ),
              routes: [
                GoRoute(
                  path: 'medical-card',
                  parentNavigatorKey: _rootKey,
                  builder: (context, state) => ModeVariant(
                    standard: (_) => const MedicalCardScreen(),
                  ),
                ),
                GoRoute(
                  path: 'personal-info',
                  parentNavigatorKey: _rootKey,
                  builder: (context, state) => ModeVariant(
                    standard: (_) => const PersonalInfoScreen(),
                  ),
                ),
                GoRoute(
                  path: 'settings',
                  parentNavigatorKey: _rootKey,
                  builder: (context, state) => ModeVariant(
                    standard: (_) => const SettingsScreen(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);
