// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get commonSave => 'Save';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonClose => 'Close';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonSend => 'Send';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonClear => 'Clear';

  @override
  String get commonBack => 'Back';

  @override
  String get commonSettings => 'Settings';

  @override
  String get commonSystem => 'System';

  @override
  String get commonNotSet => 'Not set';

  @override
  String get commonEmail => 'Email';

  @override
  String get commonToday => 'Today';

  @override
  String get commonYesterday => 'Yesterday';

  @override
  String get errorGeneric =>
      'Oops, something went wrong. Please try again later.';

  @override
  String get errorNetwork =>
      'Could not reach the server. Check your connection.';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageHelper =>
      'System uses the language of your phone.';

  @override
  String get chatVoiceUnavailable =>
      'Voice input is not available. Check microphone and speech recognition permissions in Settings.';

  @override
  String get chatHomeUsedInstead => 'Your home address is used instead.';

  @override
  String get chatLocationAskEachTime => 'Location: ask each time';

  @override
  String get chatLocationCurrent => 'Current location';

  @override
  String get chatLocationNearHome => 'Near home';

  @override
  String get chatLocationNone => 'Without a location';

  @override
  String get chatLocationSheetTitle => 'Where to search in this chat';

  @override
  String get chatLocationMyCurrent => 'My current location';

  @override
  String chatLocationHomeOption(String label) {
    return 'Home · $label';
  }

  @override
  String get chatLocationAskMe => 'Ask me each time';

  @override
  String get chatLocationSheetNote => 'For the next searches in this chat.';

  @override
  String get chatComposerHint => 'Type your health question...';

  @override
  String get chatComposerListening => 'Listening...';

  @override
  String get chatComposerStopRecording => 'Stop recording';

  @override
  String get chatComposerVoiceInput => 'Voice input';

  @override
  String get chatHeaderHistory => 'Chats history';

  @override
  String get chatNewChat => 'New chat';

  @override
  String chatHeaderLocationSemantics(String location) {
    return 'Where to search: $location. Change';
  }

  @override
  String get chatHistoryCloseBarrier => 'Close chats';

  @override
  String get chatHistoryTitle => 'Chats';

  @override
  String get chatHistorySearchHint => 'Search chats';

  @override
  String get chatHistoryEmpty => 'No chats yet';

  @override
  String chatHistoryNoMatch(String query) {
    return 'No chats match “$query”';
  }

  @override
  String chatTodayAt(String time) {
    return 'Today at $time';
  }

  @override
  String chatYesterdayAt(String time) {
    return 'Yesterday at $time';
  }

  @override
  String get chatNotMedicalAdvice =>
      'Not medical advice. Consult a professional.';

  @override
  String get chatErrorUrgentPrefix => 'If it\'s urgent, call ';

  @override
  String get chatErrorEmergencyMiddle => ' (emergency) or ';

  @override
  String get chatErrorAmbulanceSuffix => ' (ambulance).';

  @override
  String chatCallNumber(String number) {
    return 'Call $number';
  }

  @override
  String get chatGrannyErrorUrgent => 'If it’s urgent, call:';

  @override
  String get chatEmergencyName => 'emergency';

  @override
  String get chatAmbulanceName => 'ambulance';

  @override
  String chatCallNumberNamed(String number, String name) {
    return 'Call $number, $name';
  }

  @override
  String get chatGrannyYouSaid => 'You said';

  @override
  String get chatGrannyWriting => 'Writing…';

  @override
  String get chatTryAsking => 'Try asking';

  @override
  String get chatSuggestionHeadaches => 'Who treats frequent headaches?';

  @override
  String get chatSuggestionPediatrician => 'Pediatrician near me';

  @override
  String get chatWelcomeHi => 'Hi! ';

  @override
  String get chatWelcomeIntro => 'I’m your\nHealth Assistant';

  @override
  String get chatGrannyWelcomeIntro => 'I’m your Health Assistant';

  @override
  String get chatWelcomeBody =>
      'Ask about symptoms, find a doctor near you or check what to do next. I’ll keep answers short and clear.';

  @override
  String get chatWelcomeDisclaimer => 'Not a diagnosis · Emergencies: 112';

  @override
  String get chatDoctorOpensDetails => 'Opens the clinic details';

  @override
  String get chatDoctorViewDetails => 'View details';

  @override
  String get chatLocationCardTitle => 'Where should I search?';

  @override
  String get chatLocationCardReason =>
      'Share a location so I can show the nearest doctors first.';

  @override
  String get chatLocationUseCurrent => 'Use my current location';

  @override
  String get chatLocationSetHome => 'Set my home address';

  @override
  String get chatLocationRemember => 'Remember for this chat';

  @override
  String get chatLocationNotNow => 'Not now';

  @override
  String get chatLocationPrivacyNote =>
      'Used only in this chat, to sort results by distance. The assistant sees the town, not the exact point.';

  @override
  String get chatLocationFinding => 'Finding where to search…';

  @override
  String get chatLocationSending => 'Sending…';

  @override
  String get chatLocationSearchingHome => 'Searching near your home';

  @override
  String get chatLocationSearchingCurrent =>
      'Searching near your current location';

  @override
  String get chatLocationNotShared => 'Location not shared';

  @override
  String get chatLocationNoneShared => 'No location was shared';

  @override
  String get authGoogleFailed => 'Google sign-in failed. Please try again.';

  @override
  String get authNoIdToken => 'Google did not return an ID token.';

  @override
  String get authNotSignedIn => 'You are not signed in.';

  @override
  String get authRejected => 'Google sign-in was rejected by the server.';

  @override
  String get authDisabled => 'This sign-in method is disabled on the server.';

  @override
  String authFailed(int code) {
    return 'Sign-in failed ($code).';
  }

  @override
  String get authLoginUnknownError => 'Something went wrong. Please try again.';

  @override
  String get authLoginSubtitle => 'Sign in to continue';

  @override
  String get authLoginSigningIn => 'Signing in...';

  @override
  String get authLoginContinueGoogle => 'Continue with Google';

  @override
  String get authDeleteAccountTitle => 'Delete your account?';

  @override
  String get authDeleteAccountMessage =>
      'Your account, chats and everything the assistant remembers about you will be deleted from the server. Your personal information, medical card and settings will be removed from this device. This can\'t be undone.';

  @override
  String get authDeleteLocalDataTitle => 'Delete your data on this device?';

  @override
  String get authDeleteLocalDataMessage =>
      'Your personal information, medical card, settings and consents will be removed from this device for good, and you will be signed out. Your account and chats on the server are not affected.';

  @override
  String get coreLinkOpenFailed => 'Could not open this link';

  @override
  String get locationServiceOff => 'Location is off on this device.';

  @override
  String get locationTurnOn => 'Turn on';

  @override
  String get locationPermissionDenied => 'Location permission was not given.';

  @override
  String get locationBlocked => 'Location access is blocked for HealthFinder.';

  @override
  String get locationUnavailable =>
      'Could not get your location. Please try again.';

  @override
  String get coreQuestionLabel => 'Your question';

  @override
  String get coreQuestionListening => 'Listening…';

  @override
  String get coreQuestionHint => 'Type a question…';

  @override
  String get coreQuestionStopRecording => 'Stop recording';

  @override
  String get coreQuestionAskByVoice => 'Ask by voice';

  @override
  String get coreQuestionSend => 'Send question';

  @override
  String get navHome => 'Home';

  @override
  String get navChat => 'Chat';

  @override
  String get navProfile => 'Profile';

  @override
  String get registrationLanguageHeading => 'Preferred language';

  @override
  String get homeMoodVeryBad => 'Very bad';

  @override
  String get homeMoodBad => 'Bad';

  @override
  String get homeMoodOkay => 'Okay';

  @override
  String get homeMoodGood => 'Good';

  @override
  String get homeMoodGreat => 'Great';

  @override
  String get homeWeatherUvIndex => 'UV Index';

  @override
  String get homeWeatherAirPressure => 'Air Pressure';

  @override
  String get homeWeatherAirQuality => 'Air Quality';

  @override
  String get homeWeatherPollen => 'Pollen';

  @override
  String get homeWeatherHeatwaveRisk => 'Heatwave Risk';

  @override
  String get homeWeatherHumidity => 'Humidity';

  @override
  String get homeAiTitle => 'AI Health Assistant';

  @override
  String get homeAiIntro =>
      'Ask about symptoms, find clinics,\nor get health information.';

  @override
  String get homeAiOpenChat => 'Open chat';

  @override
  String get homeAiQuestionHint => 'Type your health question...';

  @override
  String get homeMedsTitle => 'Today\'s Medications';

  @override
  String get homeMedsTitleGranny => 'Today\'s medications';

  @override
  String get homeMedsOpen => 'Open medications';

  @override
  String homeMedsTaken(int taken, int total) {
    return '$taken of $total taken';
  }

  @override
  String homeMedsMoreCount(int count) {
    return '$count more';
  }

  @override
  String get homeMedsProgress => 'Today\'s progress';

  @override
  String get homeMedsMarkTaken => 'Mark as taken';

  @override
  String get homeMedsDoseTaken => 'Dose marked as taken';

  @override
  String get homeMoodTitle => 'Mood Today';

  @override
  String get homeMoodGrannyTitle => 'How do you feel?';

  @override
  String get homeMoodOpenHistory => 'Open mood history';

  @override
  String get homeMoodNoteOptional => 'Note (optional)';

  @override
  String get homeMoodSelected => 'Selected';

  @override
  String get homeMoodNoteHint => 'Add a note...';

  @override
  String get homeMoodSaving => 'Saving...';

  @override
  String get homeMoodSaved => 'Saved';

  @override
  String get homeMoodVoiceNote => 'Add a note by voice';

  @override
  String get homeWeatherTitle => 'Weather & Health';

  @override
  String homeWeatherGrannyTitle(String city) {
    return 'Weather in $city';
  }

  @override
  String get homeWeatherOpen => 'Open weather';

  @override
  String get medicalTitle => 'Medical Card';

  @override
  String get medicalSignInPrompt => 'Sign in to see your medical card.';

  @override
  String get medicalStorageNote =>
      'Information is stored locally on this device and is not shared automatically with clinicians or emergency services.';

  @override
  String get medicalSectionInfo => 'Medical information';

  @override
  String get medicalBloodType => 'Blood type';

  @override
  String get medicalPregnancyDueDate => 'Pregnancy due date';

  @override
  String get medicalDatePlaceholder => 'DD / MM / YYYY';

  @override
  String get medicalStepFreeAccess => 'Step-free access';

  @override
  String get medicalSectionInsurance => 'Insurance & GP';

  @override
  String get medicalHealthInsurance => 'Health insurance';

  @override
  String get medicalInsuranceOther => 'Other';

  @override
  String get medicalInsurerName => 'Insurer name';

  @override
  String get medicalPersonalDoctor => 'Personal doctor';

  @override
  String get medicalDoctorPhone => 'Doctor\'s phone';

  @override
  String get medicalAllergiesTitle => 'Allergies & intolerances';

  @override
  String get medicalAddAllergy => 'Add allergy or intolerance';

  @override
  String get medicalConditionsTitle => 'Chronic conditions';

  @override
  String get medicalAddCondition => 'Add condition';

  @override
  String get medicalImplantsTitle => 'Implants & devices';

  @override
  String get medicalAddImplant => 'Add implant or device';

  @override
  String get medicalSurgeriesTitle => 'Past surgeries';

  @override
  String get medicalAddSurgery => 'Add surgery';

  @override
  String get medicalContactsTitle => 'Emergency contacts';

  @override
  String get medicalAddContact => 'Add contact';

  @override
  String medicalSince(int year) {
    return 'Since $year';
  }

  @override
  String get medicalPrimary => 'Primary';

  @override
  String get medicalKindAllergy => 'Allergy';

  @override
  String get medicalKindIntolerance => 'Intolerance';

  @override
  String get medicalCategoryMedication => 'Medication';

  @override
  String get medicalCategoryFood => 'Food';

  @override
  String get medicalCategoryOther => 'Other';

  @override
  String get medicalNothingAdded => 'Nothing added';

  @override
  String get medicalSheetAddCondition => 'Add condition';

  @override
  String get medicalSheetEditCondition => 'Edit condition';

  @override
  String get medicalSheetAddAllergy => 'Add allergy';

  @override
  String get medicalSheetEditAllergy => 'Edit allergy';

  @override
  String get medicalSheetAddImplant => 'Add implant or device';

  @override
  String get medicalSheetEditImplant => 'Edit implant or device';

  @override
  String get medicalSheetAddSurgery => 'Add surgery';

  @override
  String get medicalSheetEditSurgery => 'Edit surgery';

  @override
  String get medicalSheetAddContact => 'Add emergency contact';

  @override
  String get medicalSheetEditContact => 'Edit emergency contact';

  @override
  String get medicalFieldName => 'Name';

  @override
  String get medicalFieldSinceYear => 'Since (year)';

  @override
  String get medicalFieldNote => 'Note';

  @override
  String get medicalFieldType => 'Type';

  @override
  String get medicalFieldCategory => 'Category';

  @override
  String get medicalFieldReaction => 'Reaction';

  @override
  String get medicalFieldYear => 'Year';

  @override
  String get medicalFieldRelation => 'Relation';

  @override
  String get medicalFieldPhone => 'Phone';

  @override
  String get medicalHintCondition => 'e.g. Asthma';

  @override
  String get medicalHintSinceYear => 'e.g. 2015';

  @override
  String get medicalHintAllergy => 'e.g. Penicillin';

  @override
  String get medicalHintReaction => 'e.g. Rash';

  @override
  String get medicalHintImplant => 'e.g. Pacemaker';

  @override
  String get medicalHintSurgery => 'e.g. Appendectomy';

  @override
  String get medicalHintSurgeryYear => 'e.g. 2019';

  @override
  String get medicalHintRelation => 'e.g. Mother';

  @override
  String get medicalAllergyTypeHelper =>
      'An allergy can cause a severe reaction, an intolerance cannot.';

  @override
  String get medicalPrimaryContact => 'Primary contact';

  @override
  String get medicalPrimaryContactSubtitle => 'Called first in an emergency';

  @override
  String medicalRequiredLabel(String label) {
    return '$label (required)';
  }

  @override
  String get medicalSaveError =>
      'Oops, something went wrong. Please try again.';

  @override
  String get medicalDeleteTitle => 'Delete this entry?';

  @override
  String get medicalDeleteMessage => 'It can\'t be restored.';

  @override
  String get medicalHeroKickerGranny => 'Emergency card';

  @override
  String get medicalHeroKicker => 'HEALTHFINDER · EMERGENCY CARD';

  @override
  String get medicalHeroTitle => 'Emergency Health Information';

  @override
  String get medicalHeroBody =>
      'Important information you can keep in one place.';

  @override
  String get clinicDetailsTitle => 'Clinic Details';

  @override
  String get clinicNotFound =>
      'This clinic is not saved on this phone. Ask the assistant again to find it.';

  @override
  String get clinicLoading => 'Loading…';

  @override
  String get clinicSectionContact => 'Contact information';

  @override
  String get clinicSectionDetails => 'Details';

  @override
  String get clinicSectionSource => 'Information source';

  @override
  String get clinicCall => 'Call Clinic';

  @override
  String get clinicDirections => 'Directions';

  @override
  String get clinicAddress => 'Address';

  @override
  String get clinicPhone => 'Phone';

  @override
  String clinicDirectionsTo(String address) {
    return 'Directions to $address';
  }

  @override
  String clinicCallNumber(String phone) {
    return 'Call $phone';
  }

  @override
  String clinicCallClinic(String phone) {
    return 'Call the clinic, $phone';
  }

  @override
  String clinicWriteEmail(String email) {
    return 'Write an email to $email';
  }

  @override
  String clinicDistanceAway(String distance) {
    return '$distance away';
  }

  @override
  String clinicSourceLine(String source) {
    return 'Source: $source ↗';
  }

  @override
  String clinicOpenSource(String source) {
    return 'Open the source: $source';
  }

  @override
  String get clinicSourceDisclaimer =>
      'Opening hours and contacts can change. Confirm directly with the clinic.';

  @override
  String clinicRowToday(String day) {
    return '$day (today)';
  }

  @override
  String get clinicTodayClosed => 'Closed today';

  @override
  String clinicTodayOpenNow(String hours) {
    return 'Today $hours · Open now';
  }

  @override
  String clinicTodayClosedNow(String hours) {
    return 'Today $hours · Closed now';
  }

  @override
  String clinicTodayHours(String hours) {
    return 'Today $hours';
  }

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileNotSignedIn => 'Not signed in';

  @override
  String get profileSignOut => 'Sign out';

  @override
  String get profileGroupMyHealth => 'My health';

  @override
  String get profileGroupGeneral => 'General';

  @override
  String get profileMenuMedicalCardTitle => 'Medical Card';

  @override
  String get profileMenuMedicalCardSubtitle =>
      'Blood type, allergies, conditions, medications';

  @override
  String get profileMenuMedicationsTitle => 'My Medications';

  @override
  String get profileMenuMedicationsSubtitle => 'Schedules and reminders';

  @override
  String get profileMenuMoodTitle => 'Mood Diary';

  @override
  String get profileMenuMoodSubtitle => 'Mood history and notes';

  @override
  String get profileMenuPreventionTitle => 'Prevention & Tips';

  @override
  String get profileMenuPreventionSubtitle =>
      'Articles and practical health advice';

  @override
  String get profileMenuPersonalTitle => 'Personal Information';

  @override
  String get profileMenuPersonalSubtitle =>
      'Name, date of birth, height, weight, location';

  @override
  String get profileMenuSettingsTitle => 'Settings';

  @override
  String get profileMenuSettingsSubtitle =>
      'Notifications, privacy, language, help, account';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsRepeatOff => 'Off';

  @override
  String settingsRepeatMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String settingsTermsAccepted(String date) {
    return 'Accepted $date';
  }

  @override
  String get settingsTermsNotAccepted => 'Not accepted';

  @override
  String get settingsSectionPreferences => 'App preferences';

  @override
  String get settingsSectionNotifications => 'Notifications';

  @override
  String get settingsSectionPrivacy => 'Privacy & Data';

  @override
  String get settingsSectionHelp => 'Help & Support';

  @override
  String get settingsSectionAccount => 'Account';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsEasyView => 'Easy view';

  @override
  String get settingsEasyViewSubtitle => 'Larger text and simpler screens';

  @override
  String get settingsMedReminders => 'Medication reminders';

  @override
  String get settingsMedRemindersSubtitle => 'At the times of your schedule';

  @override
  String get settingsRepeat => 'Repeat if not marked';

  @override
  String get settingsRepeatSubtitle => 'Remind again until the dose is marked';

  @override
  String get settingsMoodCheckIn => 'Mood check-in';

  @override
  String get settingsMoodCheckInSubtitle => 'A daily reminder to log your mood';

  @override
  String get settingsCheckInTime => 'Check-in time';

  @override
  String get settingsMoodCheckInTime => 'Mood check-in time';

  @override
  String get settingsHealthAlerts => 'Health alerts';

  @override
  String get settingsHealthAlertsSubtitle =>
      'Heatwaves, pollen and air quality';

  @override
  String get settingsTips => 'Tips & recommendations';

  @override
  String get settingsAiChat => 'AI chat data processing';

  @override
  String get settingsAiChatSubtitle =>
      'Your messages are processed on our server';

  @override
  String get settingsAiContext => 'Share medical card with AI';

  @override
  String get settingsAiContextSubtitle => 'Sent with your questions as context';

  @override
  String get settingsRememberLocation => 'Remember location in a chat';

  @override
  String get settingsRememberLocationSubtitle =>
      'Where to search for doctors is asked once per chat. Off: before every search';

  @override
  String get settingsAppLock => 'App lock';

  @override
  String get settingsAppLockSubtitle =>
      'Face ID or fingerprint to open the app';

  @override
  String get settingsPrivacyPolicy => 'Privacy policy';

  @override
  String get settingsTerms => 'Terms of use';

  @override
  String get settingsDeleteLocalData => 'Delete local data';

  @override
  String get settingsDeleteLocalDataSubtitle =>
      'Personal information, medical card and settings on this device';

  @override
  String get settingsFaq => 'FAQ';

  @override
  String get settingsContactSupport => 'Contact support';

  @override
  String get settingsAppVersion => 'App version';

  @override
  String get settingsSignOut => 'Sign out';

  @override
  String get settingsDeleteAccount => 'Delete account';

  @override
  String get personalTitle => 'Personal Information';

  @override
  String get personalName => 'Name';

  @override
  String get personalNameHelper =>
      'From your Google account. You can change it.';

  @override
  String get personalDateOfBirth => 'Date of birth';

  @override
  String get personalDatePlaceholder => 'DD / MM / YYYY';

  @override
  String get personalSex => 'Sex';

  @override
  String get personalSexFemale => 'Female';

  @override
  String get personalSexMale => 'Male';

  @override
  String get personalSexOther => 'Other';

  @override
  String get personalHeight => 'Height';

  @override
  String get personalHeightUnit => 'cm';

  @override
  String get personalWeight => 'Weight';

  @override
  String get personalWeightUnit => 'kg';

  @override
  String get personalHomeLocation => 'Home location';

  @override
  String get personalHomeLocationHelper => 'Used to find doctors near home.';

  @override
  String get personalSetOnMap => 'Set on map';

  @override
  String get homeLocationTitle => 'Home address';

  @override
  String get homeLocationApproximate =>
      'Your phone shares only an approximate location. Move the map so the pin is on your home.';

  @override
  String get homeLocationFinding => 'Finding the address…';

  @override
  String get homeLocationHint =>
      'Move the map so the pin is on your home, or use your current location.';

  @override
  String get homeLocationUseCurrent => 'Use my current location';

  @override
  String get homeLocationSave => 'Save home address';

  @override
  String get homeLocationRemove => 'Remove home address';

  @override
  String get homeLocationAccessAllowed => 'Location access: allowed';

  @override
  String get homeLocationAccessNotAsked =>
      'Location access: not allowed yet. The app asks when you use it.';

  @override
  String get homeLocationAccessBlocked => 'Location access: blocked';

  @override
  String get homeLocationServiceOff => 'Location is off on this device';

  @override
  String get homeLocationOpenSettings => 'Open settings';
}
