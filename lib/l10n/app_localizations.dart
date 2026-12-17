import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_sk.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('sk'),
  ];

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get commonSend;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get commonClear;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get commonSettings;

  /// No description provided for @commonSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get commonSystem;

  /// No description provided for @commonNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get commonNotSet;

  /// No description provided for @commonEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get commonEmail;

  /// No description provided for @commonToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get commonToday;

  /// No description provided for @commonYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get commonYesterday;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Oops, something went wrong. Please try again later.'**
  String get errorGeneric;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the server. Check your connection.'**
  String get errorNetwork;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageHelper.
  ///
  /// In en, this message translates to:
  /// **'System uses the language of your phone.'**
  String get settingsLanguageHelper;

  /// No description provided for @chatVoiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Voice input is not available. Check microphone and speech recognition permissions in Settings.'**
  String get chatVoiceUnavailable;

  /// No description provided for @chatHomeUsedInstead.
  ///
  /// In en, this message translates to:
  /// **'Your home address is used instead.'**
  String get chatHomeUsedInstead;

  /// No description provided for @chatLocationAskEachTime.
  ///
  /// In en, this message translates to:
  /// **'Location: ask each time'**
  String get chatLocationAskEachTime;

  /// No description provided for @chatLocationCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current location'**
  String get chatLocationCurrent;

  /// No description provided for @chatLocationNearHome.
  ///
  /// In en, this message translates to:
  /// **'Near home'**
  String get chatLocationNearHome;

  /// No description provided for @chatLocationNone.
  ///
  /// In en, this message translates to:
  /// **'Without a location'**
  String get chatLocationNone;

  /// No description provided for @chatLocationSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Where to search in this chat'**
  String get chatLocationSheetTitle;

  /// No description provided for @chatLocationMyCurrent.
  ///
  /// In en, this message translates to:
  /// **'My current location'**
  String get chatLocationMyCurrent;

  /// No description provided for @chatLocationHomeOption.
  ///
  /// In en, this message translates to:
  /// **'Home · {label}'**
  String chatLocationHomeOption(String label);

  /// No description provided for @chatLocationAskMe.
  ///
  /// In en, this message translates to:
  /// **'Ask me each time'**
  String get chatLocationAskMe;

  /// No description provided for @chatLocationSheetNote.
  ///
  /// In en, this message translates to:
  /// **'For the next searches in this chat.'**
  String get chatLocationSheetNote;

  /// No description provided for @chatComposerHint.
  ///
  /// In en, this message translates to:
  /// **'Type your health question...'**
  String get chatComposerHint;

  /// No description provided for @chatComposerListening.
  ///
  /// In en, this message translates to:
  /// **'Listening...'**
  String get chatComposerListening;

  /// No description provided for @chatComposerStopRecording.
  ///
  /// In en, this message translates to:
  /// **'Stop recording'**
  String get chatComposerStopRecording;

  /// No description provided for @chatComposerVoiceInput.
  ///
  /// In en, this message translates to:
  /// **'Voice input'**
  String get chatComposerVoiceInput;

  /// No description provided for @chatHeaderHistory.
  ///
  /// In en, this message translates to:
  /// **'Chats history'**
  String get chatHeaderHistory;

  /// No description provided for @chatNewChat.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get chatNewChat;

  /// No description provided for @chatHeaderLocationSemantics.
  ///
  /// In en, this message translates to:
  /// **'Where to search: {location}. Change'**
  String chatHeaderLocationSemantics(String location);

  /// No description provided for @chatHistoryCloseBarrier.
  ///
  /// In en, this message translates to:
  /// **'Close chats'**
  String get chatHistoryCloseBarrier;

  /// No description provided for @chatHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get chatHistoryTitle;

  /// No description provided for @chatHistorySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search chats'**
  String get chatHistorySearchHint;

  /// No description provided for @chatHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No chats yet'**
  String get chatHistoryEmpty;

  /// No description provided for @chatHistoryNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No chats match “{query}”'**
  String chatHistoryNoMatch(String query);

  /// No description provided for @chatTodayAt.
  ///
  /// In en, this message translates to:
  /// **'Today at {time}'**
  String chatTodayAt(String time);

  /// No description provided for @chatYesterdayAt.
  ///
  /// In en, this message translates to:
  /// **'Yesterday at {time}'**
  String chatYesterdayAt(String time);

  /// No description provided for @chatNotMedicalAdvice.
  ///
  /// In en, this message translates to:
  /// **'Not medical advice. Consult a professional.'**
  String get chatNotMedicalAdvice;

  /// No description provided for @chatErrorUrgentPrefix.
  ///
  /// In en, this message translates to:
  /// **'If it\'s urgent, call '**
  String get chatErrorUrgentPrefix;

  /// No description provided for @chatErrorEmergencyMiddle.
  ///
  /// In en, this message translates to:
  /// **' (emergency) or '**
  String get chatErrorEmergencyMiddle;

  /// No description provided for @chatErrorAmbulanceSuffix.
  ///
  /// In en, this message translates to:
  /// **' (ambulance).'**
  String get chatErrorAmbulanceSuffix;

  /// No description provided for @chatCallNumber.
  ///
  /// In en, this message translates to:
  /// **'Call {number}'**
  String chatCallNumber(String number);

  /// No description provided for @chatGrannyErrorUrgent.
  ///
  /// In en, this message translates to:
  /// **'If it’s urgent, call:'**
  String get chatGrannyErrorUrgent;

  /// No description provided for @chatEmergencyName.
  ///
  /// In en, this message translates to:
  /// **'emergency'**
  String get chatEmergencyName;

  /// No description provided for @chatAmbulanceName.
  ///
  /// In en, this message translates to:
  /// **'ambulance'**
  String get chatAmbulanceName;

  /// No description provided for @chatCallNumberNamed.
  ///
  /// In en, this message translates to:
  /// **'Call {number}, {name}'**
  String chatCallNumberNamed(String number, String name);

  /// No description provided for @chatGrannyYouSaid.
  ///
  /// In en, this message translates to:
  /// **'You said'**
  String get chatGrannyYouSaid;

  /// No description provided for @chatGrannyWriting.
  ///
  /// In en, this message translates to:
  /// **'Writing…'**
  String get chatGrannyWriting;

  /// No description provided for @chatTryAsking.
  ///
  /// In en, this message translates to:
  /// **'Try asking'**
  String get chatTryAsking;

  /// No description provided for @chatSuggestionHeadaches.
  ///
  /// In en, this message translates to:
  /// **'Who treats frequent headaches?'**
  String get chatSuggestionHeadaches;

  /// No description provided for @chatSuggestionPediatrician.
  ///
  /// In en, this message translates to:
  /// **'Pediatrician near me'**
  String get chatSuggestionPediatrician;

  /// No description provided for @chatWelcomeHi.
  ///
  /// In en, this message translates to:
  /// **'Hi! '**
  String get chatWelcomeHi;

  /// No description provided for @chatWelcomeIntro.
  ///
  /// In en, this message translates to:
  /// **'I’m your\nHealth Assistant'**
  String get chatWelcomeIntro;

  /// No description provided for @chatGrannyWelcomeIntro.
  ///
  /// In en, this message translates to:
  /// **'I’m your Health Assistant'**
  String get chatGrannyWelcomeIntro;

  /// No description provided for @chatWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Ask about symptoms, find a doctor near you or check what to do next. I’ll keep answers short and clear.'**
  String get chatWelcomeBody;

  /// No description provided for @chatWelcomeDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Not a diagnosis · Emergencies: 112'**
  String get chatWelcomeDisclaimer;

  /// No description provided for @chatDoctorOpensDetails.
  ///
  /// In en, this message translates to:
  /// **'Opens the clinic details'**
  String get chatDoctorOpensDetails;

  /// No description provided for @chatDoctorViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get chatDoctorViewDetails;

  /// No description provided for @chatLocationCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Where should I search?'**
  String get chatLocationCardTitle;

  /// No description provided for @chatLocationCardReason.
  ///
  /// In en, this message translates to:
  /// **'Share a location so I can show the nearest doctors first.'**
  String get chatLocationCardReason;

  /// No description provided for @chatLocationUseCurrent.
  ///
  /// In en, this message translates to:
  /// **'Use my current location'**
  String get chatLocationUseCurrent;

  /// No description provided for @chatLocationSetHome.
  ///
  /// In en, this message translates to:
  /// **'Set my home address'**
  String get chatLocationSetHome;

  /// No description provided for @chatLocationRemember.
  ///
  /// In en, this message translates to:
  /// **'Remember for this chat'**
  String get chatLocationRemember;

  /// No description provided for @chatLocationNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get chatLocationNotNow;

  /// No description provided for @chatLocationPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Used only in this chat, to sort results by distance. The assistant sees the town, not the exact point.'**
  String get chatLocationPrivacyNote;

  /// No description provided for @chatLocationFinding.
  ///
  /// In en, this message translates to:
  /// **'Finding where to search…'**
  String get chatLocationFinding;

  /// No description provided for @chatLocationSending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get chatLocationSending;

  /// No description provided for @chatLocationSearchingHome.
  ///
  /// In en, this message translates to:
  /// **'Searching near your home'**
  String get chatLocationSearchingHome;

  /// No description provided for @chatLocationSearchingCurrent.
  ///
  /// In en, this message translates to:
  /// **'Searching near your current location'**
  String get chatLocationSearchingCurrent;

  /// No description provided for @chatLocationNotShared.
  ///
  /// In en, this message translates to:
  /// **'Location not shared'**
  String get chatLocationNotShared;

  /// No description provided for @chatLocationNoneShared.
  ///
  /// In en, this message translates to:
  /// **'No location was shared'**
  String get chatLocationNoneShared;

  /// No description provided for @authGoogleFailed.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in failed. Please try again.'**
  String get authGoogleFailed;

  /// No description provided for @authNoIdToken.
  ///
  /// In en, this message translates to:
  /// **'Google did not return an ID token.'**
  String get authNoIdToken;

  /// No description provided for @authNotSignedIn.
  ///
  /// In en, this message translates to:
  /// **'You are not signed in.'**
  String get authNotSignedIn;

  /// No description provided for @authRejected.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in was rejected by the server.'**
  String get authRejected;

  /// No description provided for @authDisabled.
  ///
  /// In en, this message translates to:
  /// **'This sign-in method is disabled on the server.'**
  String get authDisabled;

  /// No description provided for @authFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed ({code}).'**
  String authFailed(int code);

  /// No description provided for @authLoginUnknownError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get authLoginUnknownError;

  /// No description provided for @authLoginContinueGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get authLoginContinueGoogle;

  /// No description provided for @authDeleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get authDeleteAccountTitle;

  /// No description provided for @authDeleteAccountMessage.
  ///
  /// In en, this message translates to:
  /// **'Your account, chats and everything the assistant remembers about you will be deleted from the server. Your personal information, medical card and settings will be removed from this device. This can\'t be undone.'**
  String get authDeleteAccountMessage;

  /// No description provided for @authDeleteLocalDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your data on this device?'**
  String get authDeleteLocalDataTitle;

  /// No description provided for @authDeleteLocalDataMessage.
  ///
  /// In en, this message translates to:
  /// **'Your personal information, medical card, settings and consents will be removed from this device for good, and you will be signed out. Your account and chats on the server are not affected.'**
  String get authDeleteLocalDataMessage;

  /// No description provided for @coreLinkOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open this link'**
  String get coreLinkOpenFailed;

  /// No description provided for @locationServiceOff.
  ///
  /// In en, this message translates to:
  /// **'Location is off on this device.'**
  String get locationServiceOff;

  /// No description provided for @locationTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get locationTurnOn;

  /// No description provided for @locationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission was not given.'**
  String get locationPermissionDenied;

  /// No description provided for @locationBlocked.
  ///
  /// In en, this message translates to:
  /// **'Location access is blocked for HealthFinder.'**
  String get locationBlocked;

  /// No description provided for @locationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not get your location. Please try again.'**
  String get locationUnavailable;

  /// No description provided for @coreQuestionLabel.
  ///
  /// In en, this message translates to:
  /// **'Your question'**
  String get coreQuestionLabel;

  /// No description provided for @coreQuestionListening.
  ///
  /// In en, this message translates to:
  /// **'Listening…'**
  String get coreQuestionListening;

  /// No description provided for @coreQuestionHint.
  ///
  /// In en, this message translates to:
  /// **'Type a question…'**
  String get coreQuestionHint;

  /// No description provided for @coreQuestionStopRecording.
  ///
  /// In en, this message translates to:
  /// **'Stop recording'**
  String get coreQuestionStopRecording;

  /// No description provided for @coreQuestionAskByVoice.
  ///
  /// In en, this message translates to:
  /// **'Ask by voice'**
  String get coreQuestionAskByVoice;

  /// No description provided for @coreQuestionSend.
  ///
  /// In en, this message translates to:
  /// **'Send question'**
  String get coreQuestionSend;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get navChat;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @registrationLanguageHeading.
  ///
  /// In en, this message translates to:
  /// **'Preferred language'**
  String get registrationLanguageHeading;

  /// No description provided for @homeMoodVeryBad.
  ///
  /// In en, this message translates to:
  /// **'Very bad'**
  String get homeMoodVeryBad;

  /// No description provided for @homeMoodBad.
  ///
  /// In en, this message translates to:
  /// **'Bad'**
  String get homeMoodBad;

  /// No description provided for @homeMoodOkay.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get homeMoodOkay;

  /// No description provided for @homeMoodGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get homeMoodGood;

  /// No description provided for @homeMoodGreat.
  ///
  /// In en, this message translates to:
  /// **'Great'**
  String get homeMoodGreat;

  /// No description provided for @homeWeatherUvIndex.
  ///
  /// In en, this message translates to:
  /// **'UV Index'**
  String get homeWeatherUvIndex;

  /// No description provided for @homeWeatherAirPressure.
  ///
  /// In en, this message translates to:
  /// **'Air Pressure'**
  String get homeWeatherAirPressure;

  /// No description provided for @homeWeatherAirQuality.
  ///
  /// In en, this message translates to:
  /// **'Air Quality'**
  String get homeWeatherAirQuality;

  /// No description provided for @homeWeatherPollen.
  ///
  /// In en, this message translates to:
  /// **'Pollen'**
  String get homeWeatherPollen;

  /// No description provided for @homeWeatherHeatwaveRisk.
  ///
  /// In en, this message translates to:
  /// **'Heatwave Risk'**
  String get homeWeatherHeatwaveRisk;

  /// No description provided for @homeWeatherHumidity.
  ///
  /// In en, this message translates to:
  /// **'Humidity'**
  String get homeWeatherHumidity;

  /// No description provided for @homeAiTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Health Assistant'**
  String get homeAiTitle;

  /// No description provided for @homeAiIntro.
  ///
  /// In en, this message translates to:
  /// **'Ask about symptoms, find clinics,\nor get health information.'**
  String get homeAiIntro;

  /// No description provided for @homeAiOpenChat.
  ///
  /// In en, this message translates to:
  /// **'Open chat'**
  String get homeAiOpenChat;

  /// No description provided for @homeAiQuestionHint.
  ///
  /// In en, this message translates to:
  /// **'Type your health question...'**
  String get homeAiQuestionHint;

  /// No description provided for @homeMedsTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Medications'**
  String get homeMedsTitle;

  /// No description provided for @homeMedsTitleGranny.
  ///
  /// In en, this message translates to:
  /// **'Today\'s medications'**
  String get homeMedsTitleGranny;

  /// No description provided for @homeMedsOpen.
  ///
  /// In en, this message translates to:
  /// **'Open medications'**
  String get homeMedsOpen;

  /// No description provided for @homeMedsTaken.
  ///
  /// In en, this message translates to:
  /// **'{taken} of {total} taken'**
  String homeMedsTaken(int taken, int total);

  /// No description provided for @homeMedsMoreCount.
  ///
  /// In en, this message translates to:
  /// **'{count} more'**
  String homeMedsMoreCount(int count);

  /// No description provided for @homeMedsProgress.
  ///
  /// In en, this message translates to:
  /// **'Today\'s progress'**
  String get homeMedsProgress;

  /// No description provided for @homeMedsMarkTaken.
  ///
  /// In en, this message translates to:
  /// **'Mark as taken'**
  String get homeMedsMarkTaken;

  /// No description provided for @homeMedsDoseTaken.
  ///
  /// In en, this message translates to:
  /// **'Dose marked as taken'**
  String get homeMedsDoseTaken;

  /// No description provided for @homeMoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Mood Today'**
  String get homeMoodTitle;

  /// No description provided for @homeMoodGrannyTitle.
  ///
  /// In en, this message translates to:
  /// **'How do you feel?'**
  String get homeMoodGrannyTitle;

  /// No description provided for @homeMoodOpenHistory.
  ///
  /// In en, this message translates to:
  /// **'Open mood history'**
  String get homeMoodOpenHistory;

  /// No description provided for @homeMoodNoteOptional.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get homeMoodNoteOptional;

  /// No description provided for @homeMoodSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get homeMoodSelected;

  /// No description provided for @homeMoodNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add a note...'**
  String get homeMoodNoteHint;

  /// No description provided for @homeMoodSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get homeMoodSaving;

  /// No description provided for @homeMoodSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get homeMoodSaved;

  /// No description provided for @homeMoodVoiceNote.
  ///
  /// In en, this message translates to:
  /// **'Add a note by voice'**
  String get homeMoodVoiceNote;

  /// No description provided for @homeWeatherTitle.
  ///
  /// In en, this message translates to:
  /// **'Weather & Health'**
  String get homeWeatherTitle;

  /// No description provided for @homeWeatherGrannyTitle.
  ///
  /// In en, this message translates to:
  /// **'Weather in {city}'**
  String homeWeatherGrannyTitle(String city);

  /// No description provided for @homeWeatherOpen.
  ///
  /// In en, this message translates to:
  /// **'Open weather'**
  String get homeWeatherOpen;

  /// No description provided for @medicalTitle.
  ///
  /// In en, this message translates to:
  /// **'Medical Card'**
  String get medicalTitle;

  /// No description provided for @medicalSignInPrompt.
  ///
  /// In en, this message translates to:
  /// **'Sign in to see your medical card.'**
  String get medicalSignInPrompt;

  /// No description provided for @medicalStorageNote.
  ///
  /// In en, this message translates to:
  /// **'Information is stored locally on this device and is not shared automatically with clinicians or emergency services.'**
  String get medicalStorageNote;

  /// No description provided for @medicalSectionInfo.
  ///
  /// In en, this message translates to:
  /// **'Medical information'**
  String get medicalSectionInfo;

  /// No description provided for @medicalBloodType.
  ///
  /// In en, this message translates to:
  /// **'Blood type'**
  String get medicalBloodType;

  /// No description provided for @medicalPregnancyDueDate.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy due date'**
  String get medicalPregnancyDueDate;

  /// No description provided for @medicalDatePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'DD / MM / YYYY'**
  String get medicalDatePlaceholder;

  /// No description provided for @medicalStepFreeAccess.
  ///
  /// In en, this message translates to:
  /// **'Step-free access'**
  String get medicalStepFreeAccess;

  /// No description provided for @medicalSectionInsurance.
  ///
  /// In en, this message translates to:
  /// **'Insurance & GP'**
  String get medicalSectionInsurance;

  /// No description provided for @medicalHealthInsurance.
  ///
  /// In en, this message translates to:
  /// **'Health insurance'**
  String get medicalHealthInsurance;

  /// No description provided for @medicalInsuranceOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get medicalInsuranceOther;

  /// No description provided for @medicalInsurerName.
  ///
  /// In en, this message translates to:
  /// **'Insurer name'**
  String get medicalInsurerName;

  /// No description provided for @medicalPersonalDoctor.
  ///
  /// In en, this message translates to:
  /// **'Personal doctor'**
  String get medicalPersonalDoctor;

  /// No description provided for @medicalDoctorPhone.
  ///
  /// In en, this message translates to:
  /// **'Doctor\'s phone'**
  String get medicalDoctorPhone;

  /// No description provided for @medicalAllergiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Allergies & intolerances'**
  String get medicalAllergiesTitle;

  /// No description provided for @medicalAddAllergy.
  ///
  /// In en, this message translates to:
  /// **'Add allergy or intolerance'**
  String get medicalAddAllergy;

  /// No description provided for @medicalConditionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Chronic conditions'**
  String get medicalConditionsTitle;

  /// No description provided for @medicalAddCondition.
  ///
  /// In en, this message translates to:
  /// **'Add condition'**
  String get medicalAddCondition;

  /// No description provided for @medicalImplantsTitle.
  ///
  /// In en, this message translates to:
  /// **'Implants & devices'**
  String get medicalImplantsTitle;

  /// No description provided for @medicalAddImplant.
  ///
  /// In en, this message translates to:
  /// **'Add implant or device'**
  String get medicalAddImplant;

  /// No description provided for @medicalSurgeriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Past surgeries'**
  String get medicalSurgeriesTitle;

  /// No description provided for @medicalAddSurgery.
  ///
  /// In en, this message translates to:
  /// **'Add surgery'**
  String get medicalAddSurgery;

  /// No description provided for @medicalContactsTitle.
  ///
  /// In en, this message translates to:
  /// **'Emergency contacts'**
  String get medicalContactsTitle;

  /// No description provided for @medicalAddContact.
  ///
  /// In en, this message translates to:
  /// **'Add contact'**
  String get medicalAddContact;

  /// No description provided for @medicalSince.
  ///
  /// In en, this message translates to:
  /// **'Since {year}'**
  String medicalSince(int year);

  /// No description provided for @medicalPrimary.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get medicalPrimary;

  /// No description provided for @medicalKindAllergy.
  ///
  /// In en, this message translates to:
  /// **'Allergy'**
  String get medicalKindAllergy;

  /// No description provided for @medicalKindIntolerance.
  ///
  /// In en, this message translates to:
  /// **'Intolerance'**
  String get medicalKindIntolerance;

  /// No description provided for @medicalCategoryMedication.
  ///
  /// In en, this message translates to:
  /// **'Medication'**
  String get medicalCategoryMedication;

  /// No description provided for @medicalCategoryFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get medicalCategoryFood;

  /// No description provided for @medicalCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get medicalCategoryOther;

  /// No description provided for @medicalNothingAdded.
  ///
  /// In en, this message translates to:
  /// **'Nothing added'**
  String get medicalNothingAdded;

  /// No description provided for @medicalSheetAddCondition.
  ///
  /// In en, this message translates to:
  /// **'Add condition'**
  String get medicalSheetAddCondition;

  /// No description provided for @medicalSheetEditCondition.
  ///
  /// In en, this message translates to:
  /// **'Edit condition'**
  String get medicalSheetEditCondition;

  /// No description provided for @medicalSheetAddAllergy.
  ///
  /// In en, this message translates to:
  /// **'Add allergy'**
  String get medicalSheetAddAllergy;

  /// No description provided for @medicalSheetEditAllergy.
  ///
  /// In en, this message translates to:
  /// **'Edit allergy'**
  String get medicalSheetEditAllergy;

  /// No description provided for @medicalSheetAddImplant.
  ///
  /// In en, this message translates to:
  /// **'Add implant or device'**
  String get medicalSheetAddImplant;

  /// No description provided for @medicalSheetEditImplant.
  ///
  /// In en, this message translates to:
  /// **'Edit implant or device'**
  String get medicalSheetEditImplant;

  /// No description provided for @medicalSheetAddSurgery.
  ///
  /// In en, this message translates to:
  /// **'Add surgery'**
  String get medicalSheetAddSurgery;

  /// No description provided for @medicalSheetEditSurgery.
  ///
  /// In en, this message translates to:
  /// **'Edit surgery'**
  String get medicalSheetEditSurgery;

  /// No description provided for @medicalSheetAddContact.
  ///
  /// In en, this message translates to:
  /// **'Add emergency contact'**
  String get medicalSheetAddContact;

  /// No description provided for @medicalSheetEditContact.
  ///
  /// In en, this message translates to:
  /// **'Edit emergency contact'**
  String get medicalSheetEditContact;

  /// No description provided for @medicalFieldName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get medicalFieldName;

  /// No description provided for @medicalFieldSinceYear.
  ///
  /// In en, this message translates to:
  /// **'Since (year)'**
  String get medicalFieldSinceYear;

  /// No description provided for @medicalFieldNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get medicalFieldNote;

  /// No description provided for @medicalFieldType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get medicalFieldType;

  /// No description provided for @medicalFieldCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get medicalFieldCategory;

  /// No description provided for @medicalFieldReaction.
  ///
  /// In en, this message translates to:
  /// **'Reaction'**
  String get medicalFieldReaction;

  /// No description provided for @medicalFieldYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get medicalFieldYear;

  /// No description provided for @medicalFieldRelation.
  ///
  /// In en, this message translates to:
  /// **'Relation'**
  String get medicalFieldRelation;

  /// No description provided for @medicalFieldPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get medicalFieldPhone;

  /// No description provided for @medicalHintCondition.
  ///
  /// In en, this message translates to:
  /// **'e.g. Asthma'**
  String get medicalHintCondition;

  /// No description provided for @medicalHintSinceYear.
  ///
  /// In en, this message translates to:
  /// **'e.g. 2015'**
  String get medicalHintSinceYear;

  /// No description provided for @medicalHintAllergy.
  ///
  /// In en, this message translates to:
  /// **'e.g. Penicillin'**
  String get medicalHintAllergy;

  /// No description provided for @medicalHintReaction.
  ///
  /// In en, this message translates to:
  /// **'e.g. Rash'**
  String get medicalHintReaction;

  /// No description provided for @medicalHintImplant.
  ///
  /// In en, this message translates to:
  /// **'e.g. Pacemaker'**
  String get medicalHintImplant;

  /// No description provided for @medicalHintSurgery.
  ///
  /// In en, this message translates to:
  /// **'e.g. Appendectomy'**
  String get medicalHintSurgery;

  /// No description provided for @medicalHintSurgeryYear.
  ///
  /// In en, this message translates to:
  /// **'e.g. 2019'**
  String get medicalHintSurgeryYear;

  /// No description provided for @medicalHintRelation.
  ///
  /// In en, this message translates to:
  /// **'e.g. Mother'**
  String get medicalHintRelation;

  /// No description provided for @medicalAllergyTypeHelper.
  ///
  /// In en, this message translates to:
  /// **'An allergy can cause a severe reaction, an intolerance cannot.'**
  String get medicalAllergyTypeHelper;

  /// No description provided for @medicalPrimaryContact.
  ///
  /// In en, this message translates to:
  /// **'Primary contact'**
  String get medicalPrimaryContact;

  /// No description provided for @medicalPrimaryContactSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Called first in an emergency'**
  String get medicalPrimaryContactSubtitle;

  /// No description provided for @medicalRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'{label} (required)'**
  String medicalRequiredLabel(String label);

  /// No description provided for @medicalSaveError.
  ///
  /// In en, this message translates to:
  /// **'Oops, something went wrong. Please try again.'**
  String get medicalSaveError;

  /// No description provided for @medicalDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this entry?'**
  String get medicalDeleteTitle;

  /// No description provided for @medicalDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'It can\'t be restored.'**
  String get medicalDeleteMessage;

  /// No description provided for @medicalHeroKickerGranny.
  ///
  /// In en, this message translates to:
  /// **'Emergency card'**
  String get medicalHeroKickerGranny;

  /// No description provided for @medicalHeroKicker.
  ///
  /// In en, this message translates to:
  /// **'HEALTHFINDER · EMERGENCY CARD'**
  String get medicalHeroKicker;

  /// No description provided for @medicalHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Emergency Health Information'**
  String get medicalHeroTitle;

  /// No description provided for @medicalHeroBody.
  ///
  /// In en, this message translates to:
  /// **'Important information you can keep in one place.'**
  String get medicalHeroBody;

  /// No description provided for @clinicDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Clinic Details'**
  String get clinicDetailsTitle;

  /// No description provided for @clinicNotFound.
  ///
  /// In en, this message translates to:
  /// **'This clinic is not saved on this phone. Ask the assistant again to find it.'**
  String get clinicNotFound;

  /// No description provided for @clinicLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get clinicLoading;

  /// No description provided for @clinicSectionContact.
  ///
  /// In en, this message translates to:
  /// **'Contact information'**
  String get clinicSectionContact;

  /// No description provided for @clinicSectionDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get clinicSectionDetails;

  /// No description provided for @clinicSectionSource.
  ///
  /// In en, this message translates to:
  /// **'Information source'**
  String get clinicSectionSource;

  /// No description provided for @clinicCall.
  ///
  /// In en, this message translates to:
  /// **'Call Clinic'**
  String get clinicCall;

  /// No description provided for @clinicDirections.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get clinicDirections;

  /// No description provided for @clinicAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get clinicAddress;

  /// No description provided for @clinicPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get clinicPhone;

  /// No description provided for @clinicDirectionsTo.
  ///
  /// In en, this message translates to:
  /// **'Directions to {address}'**
  String clinicDirectionsTo(String address);

  /// No description provided for @clinicCallNumber.
  ///
  /// In en, this message translates to:
  /// **'Call {phone}'**
  String clinicCallNumber(String phone);

  /// No description provided for @clinicCallClinic.
  ///
  /// In en, this message translates to:
  /// **'Call the clinic, {phone}'**
  String clinicCallClinic(String phone);

  /// No description provided for @clinicWriteEmail.
  ///
  /// In en, this message translates to:
  /// **'Write an email to {email}'**
  String clinicWriteEmail(String email);

  /// No description provided for @clinicDistanceAway.
  ///
  /// In en, this message translates to:
  /// **'{distance} away'**
  String clinicDistanceAway(String distance);

  /// No description provided for @clinicSourceLine.
  ///
  /// In en, this message translates to:
  /// **'Source: {source} ↗'**
  String clinicSourceLine(String source);

  /// No description provided for @clinicOpenSource.
  ///
  /// In en, this message translates to:
  /// **'Open the source: {source}'**
  String clinicOpenSource(String source);

  /// No description provided for @clinicSourceDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Opening hours and contacts can change. Confirm directly with the clinic.'**
  String get clinicSourceDisclaimer;

  /// No description provided for @clinicRowToday.
  ///
  /// In en, this message translates to:
  /// **'{day} (today)'**
  String clinicRowToday(String day);

  /// No description provided for @clinicTodayClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed today'**
  String get clinicTodayClosed;

  /// No description provided for @clinicTodayOpenNow.
  ///
  /// In en, this message translates to:
  /// **'Today {hours} · Open now'**
  String clinicTodayOpenNow(String hours);

  /// No description provided for @clinicTodayClosedNow.
  ///
  /// In en, this message translates to:
  /// **'Today {hours} · Closed now'**
  String clinicTodayClosedNow(String hours);

  /// No description provided for @clinicTodayHours.
  ///
  /// In en, this message translates to:
  /// **'Today {hours}'**
  String clinicTodayHours(String hours);

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileNotSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Not signed in'**
  String get profileNotSignedIn;

  /// No description provided for @profileSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get profileSignOut;

  /// No description provided for @profileGroupMyHealth.
  ///
  /// In en, this message translates to:
  /// **'My health'**
  String get profileGroupMyHealth;

  /// No description provided for @profileGroupGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get profileGroupGeneral;

  /// No description provided for @profileMenuMedicalCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Medical Card'**
  String get profileMenuMedicalCardTitle;

  /// No description provided for @profileMenuMedicalCardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Blood type, allergies, conditions, medications'**
  String get profileMenuMedicalCardSubtitle;

  /// No description provided for @profileMenuMedicationsTitle.
  ///
  /// In en, this message translates to:
  /// **'My Medications'**
  String get profileMenuMedicationsTitle;

  /// No description provided for @profileMenuMedicationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Schedules and reminders'**
  String get profileMenuMedicationsSubtitle;

  /// No description provided for @profileMenuMoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Mood Diary'**
  String get profileMenuMoodTitle;

  /// No description provided for @profileMenuMoodSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Mood history and notes'**
  String get profileMenuMoodSubtitle;

  /// No description provided for @profileMenuPreventionTitle.
  ///
  /// In en, this message translates to:
  /// **'Prevention & Tips'**
  String get profileMenuPreventionTitle;

  /// No description provided for @profileMenuPreventionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Articles and practical health advice'**
  String get profileMenuPreventionSubtitle;

  /// No description provided for @profileMenuPersonalTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get profileMenuPersonalTitle;

  /// No description provided for @profileMenuPersonalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Name, date of birth, height, weight, location'**
  String get profileMenuPersonalSubtitle;

  /// No description provided for @profileMenuSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get profileMenuSettingsTitle;

  /// No description provided for @profileMenuSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications, privacy, language, help, account'**
  String get profileMenuSettingsSubtitle;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsRepeatOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get settingsRepeatOff;

  /// No description provided for @settingsRepeatMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String settingsRepeatMinutes(int minutes);

  /// No description provided for @settingsTermsAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted {date}'**
  String settingsTermsAccepted(String date);

  /// No description provided for @settingsTermsNotAccepted.
  ///
  /// In en, this message translates to:
  /// **'Not accepted'**
  String get settingsTermsNotAccepted;

  /// No description provided for @settingsSectionPreferences.
  ///
  /// In en, this message translates to:
  /// **'App preferences'**
  String get settingsSectionPreferences;

  /// No description provided for @settingsSectionNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsSectionNotifications;

  /// No description provided for @settingsSectionPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Data'**
  String get settingsSectionPrivacy;

  /// No description provided for @settingsSectionHelp.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get settingsSectionHelp;

  /// No description provided for @settingsSectionAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settingsSectionAccount;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @settingsEasyView.
  ///
  /// In en, this message translates to:
  /// **'Easy view'**
  String get settingsEasyView;

  /// No description provided for @settingsEasyViewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Larger text and simpler screens'**
  String get settingsEasyViewSubtitle;

  /// No description provided for @settingsMedReminders.
  ///
  /// In en, this message translates to:
  /// **'Medication reminders'**
  String get settingsMedReminders;

  /// No description provided for @settingsMedRemindersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'At the times of your schedule'**
  String get settingsMedRemindersSubtitle;

  /// No description provided for @settingsRepeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat if not marked'**
  String get settingsRepeat;

  /// No description provided for @settingsRepeatSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remind again until the dose is marked'**
  String get settingsRepeatSubtitle;

  /// No description provided for @settingsMoodCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Mood check-in'**
  String get settingsMoodCheckIn;

  /// No description provided for @settingsMoodCheckInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A daily reminder to log your mood'**
  String get settingsMoodCheckInSubtitle;

  /// No description provided for @settingsCheckInTime.
  ///
  /// In en, this message translates to:
  /// **'Check-in time'**
  String get settingsCheckInTime;

  /// No description provided for @settingsMoodCheckInTime.
  ///
  /// In en, this message translates to:
  /// **'Mood check-in time'**
  String get settingsMoodCheckInTime;

  /// No description provided for @settingsHealthAlerts.
  ///
  /// In en, this message translates to:
  /// **'Health alerts'**
  String get settingsHealthAlerts;

  /// No description provided for @settingsHealthAlertsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Heatwaves, pollen and air quality'**
  String get settingsHealthAlertsSubtitle;

  /// No description provided for @settingsTips.
  ///
  /// In en, this message translates to:
  /// **'Tips & recommendations'**
  String get settingsTips;

  /// No description provided for @settingsAiChat.
  ///
  /// In en, this message translates to:
  /// **'AI chat data processing'**
  String get settingsAiChat;

  /// No description provided for @settingsAiChatSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your messages are processed on our server'**
  String get settingsAiChatSubtitle;

  /// No description provided for @settingsAiContext.
  ///
  /// In en, this message translates to:
  /// **'Share medical card with AI'**
  String get settingsAiContext;

  /// No description provided for @settingsAiContextSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sent with your questions as context'**
  String get settingsAiContextSubtitle;

  /// No description provided for @settingsRememberLocation.
  ///
  /// In en, this message translates to:
  /// **'Remember location in a chat'**
  String get settingsRememberLocation;

  /// No description provided for @settingsRememberLocationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Where to search for doctors is asked once per chat. Off: before every search'**
  String get settingsRememberLocationSubtitle;

  /// No description provided for @settingsAppLock.
  ///
  /// In en, this message translates to:
  /// **'App lock'**
  String get settingsAppLock;

  /// No description provided for @settingsAppLockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Face ID or fingerprint to open the app'**
  String get settingsAppLockSubtitle;

  /// No description provided for @settingsPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get settingsPrivacyPolicy;

  /// No description provided for @settingsTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get settingsTerms;

  /// No description provided for @settingsDeleteLocalData.
  ///
  /// In en, this message translates to:
  /// **'Delete local data'**
  String get settingsDeleteLocalData;

  /// No description provided for @settingsDeleteLocalDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Personal information, medical card and settings on this device'**
  String get settingsDeleteLocalDataSubtitle;

  /// No description provided for @settingsFaq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get settingsFaq;

  /// No description provided for @settingsContactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get settingsContactSupport;

  /// No description provided for @settingsAppVersion.
  ///
  /// In en, this message translates to:
  /// **'App version'**
  String get settingsAppVersion;

  /// No description provided for @settingsSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get settingsSignOut;

  /// No description provided for @settingsDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get settingsDeleteAccount;

  /// No description provided for @personalTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get personalTitle;

  /// No description provided for @personalName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get personalName;

  /// No description provided for @personalNameHelper.
  ///
  /// In en, this message translates to:
  /// **'From your Google account. You can change it.'**
  String get personalNameHelper;

  /// No description provided for @personalDateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get personalDateOfBirth;

  /// No description provided for @personalDatePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'DD / MM / YYYY'**
  String get personalDatePlaceholder;

  /// No description provided for @personalSex.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get personalSex;

  /// No description provided for @personalSexFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get personalSexFemale;

  /// No description provided for @personalSexMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get personalSexMale;

  /// No description provided for @personalSexOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get personalSexOther;

  /// No description provided for @personalHeight.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get personalHeight;

  /// No description provided for @personalHeightUnit.
  ///
  /// In en, this message translates to:
  /// **'cm'**
  String get personalHeightUnit;

  /// No description provided for @personalWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get personalWeight;

  /// No description provided for @personalWeightUnit.
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get personalWeightUnit;

  /// No description provided for @personalHomeLocation.
  ///
  /// In en, this message translates to:
  /// **'Home location'**
  String get personalHomeLocation;

  /// No description provided for @personalHomeLocationHelper.
  ///
  /// In en, this message translates to:
  /// **'Used to find doctors near home.'**
  String get personalHomeLocationHelper;

  /// No description provided for @personalSetOnMap.
  ///
  /// In en, this message translates to:
  /// **'Set on map'**
  String get personalSetOnMap;

  /// No description provided for @homeLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Home address'**
  String get homeLocationTitle;

  /// No description provided for @homeLocationApproximate.
  ///
  /// In en, this message translates to:
  /// **'Your phone shares only an approximate location. Move the map so the pin is on your home.'**
  String get homeLocationApproximate;

  /// No description provided for @homeLocationFinding.
  ///
  /// In en, this message translates to:
  /// **'Finding the address…'**
  String get homeLocationFinding;

  /// No description provided for @homeLocationHint.
  ///
  /// In en, this message translates to:
  /// **'Move the map so the pin is on your home, or use your current location.'**
  String get homeLocationHint;

  /// No description provided for @homeLocationUseCurrent.
  ///
  /// In en, this message translates to:
  /// **'Use my current location'**
  String get homeLocationUseCurrent;

  /// No description provided for @homeLocationSave.
  ///
  /// In en, this message translates to:
  /// **'Save home address'**
  String get homeLocationSave;

  /// No description provided for @homeLocationRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove home address'**
  String get homeLocationRemove;

  /// No description provided for @homeLocationAccessAllowed.
  ///
  /// In en, this message translates to:
  /// **'Location access: allowed'**
  String get homeLocationAccessAllowed;

  /// No description provided for @homeLocationAccessNotAsked.
  ///
  /// In en, this message translates to:
  /// **'Location access: not allowed yet. The app asks when you use it.'**
  String get homeLocationAccessNotAsked;

  /// No description provided for @homeLocationAccessBlocked.
  ///
  /// In en, this message translates to:
  /// **'Location access: blocked'**
  String get homeLocationAccessBlocked;

  /// No description provided for @homeLocationServiceOff.
  ///
  /// In en, this message translates to:
  /// **'Location is off on this device'**
  String get homeLocationServiceOff;

  /// No description provided for @homeLocationOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get homeLocationOpenSettings;

  /// No description provided for @onboardingSkipForNow.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get onboardingSkipForNow;

  /// No description provided for @onboardingContinueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinueLabel;

  /// No description provided for @onboardingFinishSetupLater.
  ///
  /// In en, this message translates to:
  /// **'Finish setup later'**
  String get onboardingFinishSetupLater;

  /// No description provided for @onboardingStepOfTotal.
  ///
  /// In en, this message translates to:
  /// **'STEP {number} OF {total}'**
  String onboardingStepOfTotal(int number, int total);

  /// No description provided for @onboardingStepOfTotalA11y.
  ///
  /// In en, this message translates to:
  /// **'Step {number} of {total}'**
  String onboardingStepOfTotalA11y(int number, int total);

  /// No description provided for @onboardingStepKicker.
  ///
  /// In en, this message translates to:
  /// **'STEP {number}  •  {name}'**
  String onboardingStepKicker(int number, String name);

  /// No description provided for @onboardingUpdateLater.
  ///
  /// In en, this message translates to:
  /// **'You can update this information later.'**
  String get onboardingUpdateLater;

  /// No description provided for @onboardingAddNameToContinue.
  ///
  /// In en, this message translates to:
  /// **'Add your name to continue.'**
  String get onboardingAddNameToContinue;

  /// No description provided for @onboardingUseAnotherAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Use another account?'**
  String get onboardingUseAnotherAccountTitle;

  /// No description provided for @onboardingUseAnotherAccountText.
  ///
  /// In en, this message translates to:
  /// **'You will be signed out. What you entered so far stays with this account.'**
  String get onboardingUseAnotherAccountText;

  /// No description provided for @onboardingStay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get onboardingStay;

  /// No description provided for @onboardingCouldNotSave.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Please try again.'**
  String get onboardingCouldNotSave;

  /// No description provided for @registrationWelcomeKicker.
  ///
  /// In en, this message translates to:
  /// **'WELCOME'**
  String get registrationWelcomeKicker;

  /// No description provided for @registrationIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Health, made simpler.'**
  String get registrationIntroTitle;

  /// No description provided for @registrationIntroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find care, manage medication and\nkeep your health notes together.'**
  String get registrationIntroSubtitle;

  /// No description provided for @registrationIntroCareTitle.
  ///
  /// In en, this message translates to:
  /// **'Find the right care'**
  String get registrationIntroCareTitle;

  /// No description provided for @registrationIntroCareText.
  ///
  /// In en, this message translates to:
  /// **'Explore clinics and get guidance nearby.'**
  String get registrationIntroCareText;

  /// No description provided for @registrationIntroMedsTitle.
  ///
  /// In en, this message translates to:
  /// **'Remember your medication'**
  String get registrationIntroMedsTitle;

  /// No description provided for @registrationIntroMedsText.
  ///
  /// In en, this message translates to:
  /// **'Daily schedules and optional reminders.'**
  String get registrationIntroMedsText;

  /// No description provided for @registrationIntroSetupHint.
  ///
  /// In en, this message translates to:
  /// **'Set up your profile in a few simple steps.'**
  String get registrationIntroSetupHint;

  /// No description provided for @registrationGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get registrationGetStarted;

  /// No description provided for @registrationHaveAccountLogIn.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Log in'**
  String get registrationHaveAccountLogIn;

  /// No description provided for @authLoginAccountSection.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT'**
  String get authLoginAccountSection;

  /// No description provided for @authLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to HealthFinder'**
  String get authLoginTitle;

  /// No description provided for @authLoginDescription.
  ///
  /// In en, this message translates to:
  /// **'Use your Google account. No new password to remember.'**
  String get authLoginDescription;

  /// No description provided for @authLoginSignOutAnyTime.
  ///
  /// In en, this message translates to:
  /// **'You can sign out at any time in Settings.'**
  String get authLoginSignOutAnyTime;

  /// No description provided for @authLoginWhatAppGetsTitle.
  ///
  /// In en, this message translates to:
  /// **'What HealthFinder gets'**
  String get authLoginWhatAppGetsTitle;

  /// No description provided for @authLoginWhatAppGetsText.
  ///
  /// In en, this message translates to:
  /// **'Your name and email, to create your profile. Nothing else from your Google account.'**
  String get authLoginWhatAppGetsText;

  /// No description provided for @authLoginConsentStart.
  ///
  /// In en, this message translates to:
  /// **'I agree to the '**
  String get authLoginConsentStart;

  /// No description provided for @authLoginTermsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get authLoginTermsOfService;

  /// No description provided for @authLoginConsentMiddle.
  ///
  /// In en, this message translates to:
  /// **' and have read the '**
  String get authLoginConsentMiddle;

  /// No description provided for @authLoginPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get authLoginPrivacyPolicy;

  /// No description provided for @authLoginConsentEnd.
  ///
  /// In en, this message translates to:
  /// **'.'**
  String get authLoginConsentEnd;

  /// No description provided for @authLoginHealthStaysOnPhone.
  ///
  /// In en, this message translates to:
  /// **'Your health details stay on this phone.'**
  String get authLoginHealthStaysOnPhone;

  /// No description provided for @authLoginTickToContinue.
  ///
  /// In en, this message translates to:
  /// **'Tick the box above to continue.'**
  String get authLoginTickToContinue;

  /// No description provided for @onboardingSigningIn.
  ///
  /// In en, this message translates to:
  /// **'Signing in…'**
  String get onboardingSigningIn;

  /// No description provided for @onboardingFinishSetupChip.
  ///
  /// In en, this message translates to:
  /// **'Finish setup · {count}'**
  String onboardingFinishSetupChip(int count);

  /// No description provided for @onboardingFinishSetupA11y.
  ///
  /// In en, this message translates to:
  /// **'Finish setting up your profile, steps left: {count}'**
  String onboardingFinishSetupA11y(int count);

  /// No description provided for @onboardingPermLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get onboardingPermLocation;

  /// No description provided for @onboardingPermMicrophone.
  ///
  /// In en, this message translates to:
  /// **'Microphone'**
  String get onboardingPermMicrophone;

  /// No description provided for @onboardingPermissionsSection.
  ///
  /// In en, this message translates to:
  /// **'PERMISSIONS'**
  String get onboardingPermissionsSection;

  /// No description provided for @onboardingPermTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow what helps you'**
  String get onboardingPermTitle;

  /// No description provided for @onboardingPermDescription.
  ///
  /// In en, this message translates to:
  /// **'Each one is optional. Your phone asks you to confirm it.'**
  String get onboardingPermDescription;

  /// No description provided for @onboardingPermAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allowed. Tap to change it in your phone settings.'**
  String get onboardingPermAllowed;

  /// No description provided for @onboardingPermLocationBlocked.
  ///
  /// In en, this message translates to:
  /// **'Blocked in your phone settings. Tap to open them.'**
  String get onboardingPermLocationBlocked;

  /// No description provided for @onboardingPermLocationText.
  ///
  /// In en, this message translates to:
  /// **'Find doctors near you. Only while you use the app.'**
  String get onboardingPermLocationText;

  /// No description provided for @onboardingPermMicrophoneText.
  ///
  /// In en, this message translates to:
  /// **'Ask your questions by voice.'**
  String get onboardingPermMicrophoneText;

  /// No description provided for @onboardingPermChangeLaterTitle.
  ///
  /// In en, this message translates to:
  /// **'You can change this later'**
  String get onboardingPermChangeLaterTitle;

  /// No description provided for @onboardingPermChangeLaterText.
  ///
  /// In en, this message translates to:
  /// **'In your phone\'s settings. Notifications are asked when you turn on a reminder.'**
  String get onboardingPermChangeLaterText;

  /// No description provided for @onboardingAboutYouSection.
  ///
  /// In en, this message translates to:
  /// **'ABOUT YOU'**
  String get onboardingAboutYouSection;

  /// No description provided for @onboardingAboutYouTitle.
  ///
  /// In en, this message translates to:
  /// **'A little about you'**
  String get onboardingAboutYouTitle;

  /// No description provided for @onboardingAboutYouDescription.
  ///
  /// In en, this message translates to:
  /// **'Your name comes from Google. Everything else is optional.'**
  String get onboardingAboutYouDescription;

  /// No description provided for @onboardingNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name *'**
  String get onboardingNameRequired;

  /// No description provided for @onboardingNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your preferred name'**
  String get onboardingNameHint;

  /// No description provided for @onboardingDateOfBirthOptional.
  ///
  /// In en, this message translates to:
  /// **'Date of birth (optional)'**
  String get onboardingDateOfBirthOptional;

  /// No description provided for @onboardingSexOptional.
  ///
  /// In en, this message translates to:
  /// **'Sex (optional)'**
  String get onboardingSexOptional;

  /// No description provided for @onboardingHeightOptional.
  ///
  /// In en, this message translates to:
  /// **'Height (optional)'**
  String get onboardingHeightOptional;

  /// No description provided for @onboardingWeightOptional.
  ///
  /// In en, this message translates to:
  /// **'Weight (optional)'**
  String get onboardingWeightOptional;

  /// No description provided for @onboardingShareComfortableTitle.
  ///
  /// In en, this message translates to:
  /// **'Only share what is comfortable'**
  String get onboardingShareComfortableTitle;

  /// No description provided for @onboardingShareComfortableText.
  ///
  /// In en, this message translates to:
  /// **'You can add health details later.'**
  String get onboardingShareComfortableText;

  /// No description provided for @onboardingHomeSection.
  ///
  /// In en, this message translates to:
  /// **'HOME LOCATION'**
  String get onboardingHomeSection;

  /// No description provided for @onboardingHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Where is home?'**
  String get onboardingHomeTitle;

  /// No description provided for @onboardingHomeDescription.
  ///
  /// In en, this message translates to:
  /// **'Used to find doctors near home when your location is off.'**
  String get onboardingHomeDescription;

  /// No description provided for @onboardingDontKnow.
  ///
  /// In en, this message translates to:
  /// **'I don\'t know'**
  String get onboardingDontKnow;

  /// No description provided for @onboardingMedicalSection.
  ///
  /// In en, this message translates to:
  /// **'MEDICAL CARD'**
  String get onboardingMedicalSection;

  /// No description provided for @onboardingMedBasicsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your medical card'**
  String get onboardingMedBasicsTitle;

  /// No description provided for @onboardingMedBasicsDescription.
  ///
  /// In en, this message translates to:
  /// **'Useful in an emergency and to find the right doctor. All optional.'**
  String get onboardingMedBasicsDescription;

  /// No description provided for @onboardingSelectBloodType.
  ///
  /// In en, this message translates to:
  /// **'Select blood type'**
  String get onboardingSelectBloodType;

  /// No description provided for @onboardingOtherInsurer.
  ///
  /// In en, this message translates to:
  /// **'Other insurer'**
  String get onboardingOtherInsurer;

  /// No description provided for @onboardingOtherInsurerHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. a foreign insurer'**
  String get onboardingOtherInsurerHint;

  /// No description provided for @onboardingGpName.
  ///
  /// In en, this message translates to:
  /// **'GP name'**
  String get onboardingGpName;

  /// No description provided for @onboardingGpNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your general practitioner'**
  String get onboardingGpNameHint;

  /// No description provided for @onboardingGpPhone.
  ///
  /// In en, this message translates to:
  /// **'GP phone'**
  String get onboardingGpPhone;

  /// No description provided for @onboardingPrivateMedicalTitle.
  ///
  /// In en, this message translates to:
  /// **'Private medical information'**
  String get onboardingPrivateMedicalTitle;

  /// No description provided for @onboardingPrivateMedicalText.
  ///
  /// In en, this message translates to:
  /// **'Stored on this phone. Edit or remove these details anytime.'**
  String get onboardingPrivateMedicalText;

  /// No description provided for @onboardingExpectedDueDate.
  ///
  /// In en, this message translates to:
  /// **'Expected due date'**
  String get onboardingExpectedDueDate;

  /// No description provided for @onboardingMedDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'A few more details'**
  String get onboardingMedDetailsTitle;

  /// No description provided for @onboardingMedDetailsDescription.
  ///
  /// In en, this message translates to:
  /// **'Answer only what applies to you.'**
  String get onboardingMedDetailsDescription;

  /// No description provided for @onboardingArePregnant.
  ///
  /// In en, this message translates to:
  /// **'Are you pregnant?'**
  String get onboardingArePregnant;

  /// No description provided for @onboardingYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get onboardingYes;

  /// No description provided for @onboardingNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get onboardingNo;

  /// No description provided for @onboardingExpectedDueDateRequired.
  ///
  /// In en, this message translates to:
  /// **'Expected due date *'**
  String get onboardingExpectedDueDateRequired;

  /// No description provided for @onboardingChooseDate.
  ///
  /// In en, this message translates to:
  /// **'Choose a date'**
  String get onboardingChooseDate;

  /// No description provided for @onboardingDueDateHelper.
  ///
  /// In en, this message translates to:
  /// **'Required if Yes. Hidden after this date.'**
  String get onboardingDueDateHelper;

  /// No description provided for @onboardingStepFreeText.
  ///
  /// In en, this message translates to:
  /// **'Wheelchair or stroller. Used to filter places.'**
  String get onboardingStepFreeText;

  /// No description provided for @onboardingNotesOptional.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get onboardingNotesOptional;

  /// No description provided for @onboardingNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Anything else doctors should know'**
  String get onboardingNotesHint;

  /// No description provided for @onboardingHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Health history'**
  String get onboardingHistoryTitle;

  /// No description provided for @onboardingHistoryDescription.
  ///
  /// In en, this message translates to:
  /// **'Add what you know. Each entry opens a short form.'**
  String get onboardingHistoryDescription;

  /// No description provided for @onboardingAllergiesIntolerances.
  ///
  /// In en, this message translates to:
  /// **'Allergies and intolerances'**
  String get onboardingAllergiesIntolerances;

  /// No description provided for @onboardingImplantsTitle.
  ///
  /// In en, this message translates to:
  /// **'Implants and surgeries'**
  String get onboardingImplantsTitle;

  /// No description provided for @onboardingImplantsDescription.
  ///
  /// In en, this message translates to:
  /// **'Devices and past operations doctors should know about.'**
  String get onboardingImplantsDescription;

  /// No description provided for @onboardingImplantsDevices.
  ///
  /// In en, this message translates to:
  /// **'Implants and devices'**
  String get onboardingImplantsDevices;

  /// No description provided for @onboardingAddImplant.
  ///
  /// In en, this message translates to:
  /// **'Add implant'**
  String get onboardingAddImplant;

  /// No description provided for @onboardingEmergencyDescription.
  ///
  /// In en, this message translates to:
  /// **'People to call if something happens to you.'**
  String get onboardingEmergencyDescription;

  /// No description provided for @onboardingContacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get onboardingContacts;

  /// No description provided for @onboardingShownOnCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Shown on your medical card'**
  String get onboardingShownOnCardTitle;

  /// No description provided for @onboardingShownOnCardText.
  ///
  /// In en, this message translates to:
  /// **'So others can call them in an emergency. One contact can be primary.'**
  String get onboardingShownOnCardText;

  /// No description provided for @onboardingPreferencesSection.
  ///
  /// In en, this message translates to:
  /// **'PREFERENCES'**
  String get onboardingPreferencesSection;

  /// No description provided for @onboardingPrefTitle.
  ///
  /// In en, this message translates to:
  /// **'Make it yours'**
  String get onboardingPrefTitle;

  /// No description provided for @onboardingPrefDescription.
  ///
  /// In en, this message translates to:
  /// **'Reminders and privacy. Change them any time in Settings.'**
  String get onboardingPrefDescription;

  /// No description provided for @onboardingMedicationRemindersText.
  ///
  /// In en, this message translates to:
  /// **'At the times of your schedule.'**
  String get onboardingMedicationRemindersText;

  /// No description provided for @onboardingMoodCheckInText.
  ///
  /// In en, this message translates to:
  /// **'A daily reminder to log your mood.'**
  String get onboardingMoodCheckInText;

  /// No description provided for @onboardingPrivacyChoices.
  ///
  /// In en, this message translates to:
  /// **'Privacy choices'**
  String get onboardingPrivacyChoices;

  /// No description provided for @onboardingPersonalizeAi.
  ///
  /// In en, this message translates to:
  /// **'Personalize AI suggestions'**
  String get onboardingPersonalizeAi;

  /// No description provided for @onboardingPersonalizeAiText.
  ///
  /// In en, this message translates to:
  /// **'Shares your medical card with the assistant. Only if you choose. Off by default.'**
  String get onboardingPersonalizeAiText;

  /// No description provided for @onboardingChoicesYoursTitle.
  ///
  /// In en, this message translates to:
  /// **'Your choices are always yours'**
  String get onboardingChoicesYoursTitle;

  /// No description provided for @onboardingChoicesYoursText.
  ///
  /// In en, this message translates to:
  /// **'Change these settings at any time.'**
  String get onboardingChoicesYoursText;

  /// No description provided for @onboardingReviewMySetup.
  ///
  /// In en, this message translates to:
  /// **'Review my setup'**
  String get onboardingReviewMySetup;

  /// No description provided for @onboardingReadyKicker.
  ///
  /// In en, this message translates to:
  /// **'READY'**
  String get onboardingReadyKicker;

  /// No description provided for @onboardingYourSetup.
  ///
  /// In en, this message translates to:
  /// **'Your setup'**
  String get onboardingYourSetup;

  /// No description provided for @onboardingAboutYou.
  ///
  /// In en, this message translates to:
  /// **'About you'**
  String get onboardingAboutYou;

  /// No description provided for @onboardingMedications.
  ///
  /// In en, this message translates to:
  /// **'Medications'**
  String get onboardingMedications;

  /// No description provided for @onboardingPermissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get onboardingPermissions;

  /// No description provided for @onboardingDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get onboardingDone;

  /// No description provided for @onboardingOpenApp.
  ///
  /// In en, this message translates to:
  /// **'Open HealthFinder'**
  String get onboardingOpenApp;

  /// No description provided for @onboardingRevisitSettings.
  ///
  /// In en, this message translates to:
  /// **'You can always revisit Settings.'**
  String get onboardingRevisitSettings;

  /// No description provided for @onboardingSetupComplete.
  ///
  /// In en, this message translates to:
  /// **'SETUP COMPLETE'**
  String get onboardingSetupComplete;

  /// No description provided for @onboardingAllSet.
  ///
  /// In en, this message translates to:
  /// **'You\'re all set!'**
  String get onboardingAllSet;

  /// No description provided for @onboardingProfileReady.
  ///
  /// In en, this message translates to:
  /// **'Your profile is ready.\nEdit any detail anytime.'**
  String get onboardingProfileReady;

  /// No description provided for @onboardingMedicalCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Medical card'**
  String get onboardingMedicalCardTitle;

  /// No description provided for @onboardingRemindersPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Reminders & privacy'**
  String get onboardingRemindersPrivacy;

  /// No description provided for @onboardingSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Signed in'**
  String get onboardingSignedIn;

  /// No description provided for @onboardingPartsShort.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String onboardingPartsShort(int done, int total);

  /// No description provided for @onboardingSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get onboardingSkipped;

  /// No description provided for @onboardingComesLater.
  ///
  /// In en, this message translates to:
  /// **'Comes later'**
  String get onboardingComesLater;

  /// No description provided for @onboardingSkippedList.
  ///
  /// In en, this message translates to:
  /// **'Skipped: {names}'**
  String onboardingSkippedList(String names);

  /// No description provided for @onboardingTapToSetUp.
  ///
  /// In en, this message translates to:
  /// **'Tap to set it up now'**
  String get onboardingTapToSetUp;

  /// No description provided for @onboardingLegendSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped · tap a section to finish it'**
  String get onboardingLegendSkipped;

  /// No description provided for @onboardingPartPermissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get onboardingPartPermissions;

  /// No description provided for @onboardingPartPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get onboardingPartPersonal;

  /// No description provided for @onboardingPartMedicalBasics.
  ///
  /// In en, this message translates to:
  /// **'Basics'**
  String get onboardingPartMedicalBasics;

  /// No description provided for @onboardingPartMedicalDetails.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy & access'**
  String get onboardingPartMedicalDetails;

  /// No description provided for @onboardingPartHealthHistory.
  ///
  /// In en, this message translates to:
  /// **'Health history'**
  String get onboardingPartHealthHistory;

  /// No description provided for @onboardingPartImplants.
  ///
  /// In en, this message translates to:
  /// **'Implants & surgeries'**
  String get onboardingPartImplants;

  /// No description provided for @onboardingPartPreferences.
  ///
  /// In en, this message translates to:
  /// **'Reminders & privacy'**
  String get onboardingPartPreferences;

  /// No description provided for @onboardingPermTurnOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn it off in the phone settings'**
  String get onboardingPermTurnOffTitle;

  /// No description provided for @onboardingPermTurnOffText.
  ///
  /// In en, this message translates to:
  /// **'HealthFinder can\'t take a permission back by itself. In the phone settings open Permissions → {name} and choose Don\'t allow.'**
  String onboardingPermTurnOffText(String name);

  /// No description provided for @onboardingPermBlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'{name} is blocked'**
  String onboardingPermBlockedTitle(String name);

  /// No description provided for @onboardingPermBlockedText.
  ///
  /// In en, this message translates to:
  /// **'Android won\'t ask again. In the phone settings open Permissions → {name} and allow it.'**
  String onboardingPermBlockedText(String name);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'sk'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'sk':
      return AppLocalizationsSk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
