/// All route paths in one place, so screens never hardcode strings.
abstract final class AppRoutes {
  /// First launch: language, then the welcome screen ([intro]).
  static const welcome = '/welcome';
  static const intro = '/intro';
  static const login = '/login';

  /// First-launch setup after sign-in; [onboardingResume] continues it.
  static const onboarding = '/onboarding';
  static const onboardingResume = '/onboarding?resume=1';
  static const home = '/home';
  static const chat = '/chat';
  static const profile = '/profile';

  static String clinicDetails(String clinicId) => '/chat/clinic/$clinicId';
  static const medicalCard = '/profile/medical-card';
  static const personalInfo = '/profile/personal-info';
  static const settings = '/profile/settings';

  /// Top level, not under /profile: it is opened from the profile and from
  /// the chat, and must return to where it was opened.
  static const homeLocation = '/home-location';
}
