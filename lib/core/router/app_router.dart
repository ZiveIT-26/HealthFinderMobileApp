import 'package:health_finder/features/home/presentation/screens/granny/home_granny_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../auth/auth_controller.dart';
import '../mode/mode_variant.dart';
import '../../features/ai_chat/screens/ai_chat_screen.dart';
import '../../features/ai_chat/models/chat_prompt_request.dart';
import '../../features/ai_chat/screens/granny/ai_chat_granny_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/clinics/presentation/screens/clinic_details_screen.dart';
import '../../features/clinics/presentation/screens/granny/clinic_details_granny_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/medical_card/presentation/screens/medical_card_screen.dart';
import '../../features/profile/presentation/screens/home_location_screen.dart';
import '../../features/profile/presentation/screens/personal_info_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/profile/presentation/screens/settings_screen.dart';
import 'app_routes.dart';
import 'app_shell.dart';

// Every screen goes through ModeVariant: its Granny mode variant is added
// there (docs/granny-mode.md). The login stays the same in both modes.

/// Root navigator. Routes with parentNavigatorKey: _rootKey
/// open above the bottom navigation (without it).
final _rootKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: _rootKey,
  initialLocation: AppRoutes.home,
  // Re-run redirect whenever the user signs in or out.
  refreshListenable: authController,
  redirect: (context, state) {
    final onLogin = state.matchedLocation == AppRoutes.login;
    if (!authController.isSignedIn) return onLogin ? null : AppRoutes.login;
    if (onLogin) return AppRoutes.home;
    return null;
  },
  routes: [
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const LoginScreen(),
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
