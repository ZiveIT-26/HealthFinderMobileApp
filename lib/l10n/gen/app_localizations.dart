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
/// import 'gen/app_localizations.dart';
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

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @skipForNow.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get skipForNow;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @finishSetupLater.
  ///
  /// In en, this message translates to:
  /// **'Finish setup later'**
  String get finishSetupLater;

  /// No description provided for @stepOfTotal.
  ///
  /// In en, this message translates to:
  /// **'STEP {number} OF {total}'**
  String stepOfTotal(int number, int total);

  /// No description provided for @stepOfTotalA11y.
  ///
  /// In en, this message translates to:
  /// **'Step {number} of {total}'**
  String stepOfTotalA11y(int number, int total);

  /// No description provided for @stepKicker.
  ///
  /// In en, this message translates to:
  /// **'STEP {number}  •  {name}'**
  String stepKicker(int number, String name);

  /// No description provided for @updateLater.
  ///
  /// In en, this message translates to:
  /// **'You can update this information later.'**
  String get updateLater;

  /// No description provided for @addNameToContinue.
  ///
  /// In en, this message translates to:
  /// **'Add your name to continue.'**
  String get addNameToContinue;

  /// No description provided for @useAnotherAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Use another account?'**
  String get useAnotherAccountTitle;

  /// No description provided for @useAnotherAccountText.
  ///
  /// In en, this message translates to:
  /// **'You will be signed out. What you entered so far stays with this account.'**
  String get useAnotherAccountText;

  /// No description provided for @stay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get stay;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @couldNotSave.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Please try again.'**
  String get couldNotSave;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @preferredLanguage.
  ///
  /// In en, this message translates to:
  /// **'Preferred language'**
  String get preferredLanguage;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @welcomeKicker.
  ///
  /// In en, this message translates to:
  /// **'WELCOME'**
  String get welcomeKicker;

  /// No description provided for @introTitle.
  ///
  /// In en, this message translates to:
  /// **'Health, made simpler.'**
  String get introTitle;

  /// No description provided for @introSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find care, manage medication and\nkeep your health notes together.'**
  String get introSubtitle;

  /// No description provided for @introCareTitle.
  ///
  /// In en, this message translates to:
  /// **'Find the right care'**
  String get introCareTitle;

  /// No description provided for @introCareText.
  ///
  /// In en, this message translates to:
  /// **'Explore clinics and get guidance nearby.'**
  String get introCareText;

  /// No description provided for @introMedsTitle.
  ///
  /// In en, this message translates to:
  /// **'Remember your medication'**
  String get introMedsTitle;

  /// No description provided for @introMedsText.
  ///
  /// In en, this message translates to:
  /// **'Daily schedules and optional reminders.'**
  String get introMedsText;

  /// No description provided for @introSetupHint.
  ///
  /// In en, this message translates to:
  /// **'Set up your profile in a few simple steps.'**
  String get introSetupHint;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @haveAccountLogIn.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Log in'**
  String get haveAccountLogIn;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get somethingWentWrong;

  /// No description provided for @accountSection.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT'**
  String get accountSection;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to HealthFinder'**
  String get loginTitle;

  /// No description provided for @loginDescription.
  ///
  /// In en, this message translates to:
  /// **'Use your Google account. No new password to remember.'**
  String get loginDescription;

  /// No description provided for @signOutAnyTime.
  ///
  /// In en, this message translates to:
  /// **'You can sign out at any time in Settings.'**
  String get signOutAnyTime;

  /// No description provided for @whatAppGetsTitle.
  ///
  /// In en, this message translates to:
  /// **'What HealthFinder gets'**
  String get whatAppGetsTitle;

  /// No description provided for @whatAppGetsText.
  ///
  /// In en, this message translates to:
  /// **'Your name and email, to create your profile. Nothing else from your Google account.'**
  String get whatAppGetsText;

  /// No description provided for @consentStart.
  ///
  /// In en, this message translates to:
  /// **'I agree to the '**
  String get consentStart;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @consentMiddle.
  ///
  /// In en, this message translates to:
  /// **' and have read the '**
  String get consentMiddle;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @consentEnd.
  ///
  /// In en, this message translates to:
  /// **'.'**
  String get consentEnd;

  /// No description provided for @healthStaysOnPhone.
  ///
  /// In en, this message translates to:
  /// **'Your health details stay on this phone.'**
  String get healthStaysOnPhone;

  /// No description provided for @tickToContinue.
  ///
  /// In en, this message translates to:
  /// **'Tick the box above to continue.'**
  String get tickToContinue;

  /// No description provided for @signingIn.
  ///
  /// In en, this message translates to:
  /// **'Signing in…'**
  String get signingIn;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @finishSetupChip.
  ///
  /// In en, this message translates to:
  /// **'Finish setup · {count}'**
  String finishSetupChip(int count);

  /// No description provided for @finishSetupA11y.
  ///
  /// In en, this message translates to:
  /// **'Finish setting up your profile, steps left: {count}'**
  String finishSetupA11y(int count);

  /// No description provided for @permLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get permLocation;

  /// No description provided for @permMicrophone.
  ///
  /// In en, this message translates to:
  /// **'Microphone'**
  String get permMicrophone;

  /// No description provided for @permBlocked.
  ///
  /// In en, this message translates to:
  /// **'HealthFinder has no access to: {names}. You can allow it in the phone settings.'**
  String permBlocked(String names);

  /// No description provided for @permissionsSection.
  ///
  /// In en, this message translates to:
  /// **'PERMISSIONS'**
  String get permissionsSection;

  /// No description provided for @permTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow what helps you'**
  String get permTitle;

  /// No description provided for @permDescription.
  ///
  /// In en, this message translates to:
  /// **'Each one is optional. Your phone asks you to confirm it.'**
  String get permDescription;

  /// No description provided for @permAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allowed. Tap to change it in your phone settings.'**
  String get permAllowed;

  /// No description provided for @permLocationBlocked.
  ///
  /// In en, this message translates to:
  /// **'Blocked in your phone settings. Tap to open them.'**
  String get permLocationBlocked;

  /// No description provided for @permLocationText.
  ///
  /// In en, this message translates to:
  /// **'Find doctors near you. Only while you use the app.'**
  String get permLocationText;

  /// No description provided for @permMicrophoneText.
  ///
  /// In en, this message translates to:
  /// **'Ask your questions by voice.'**
  String get permMicrophoneText;

  /// No description provided for @permChangeLaterTitle.
  ///
  /// In en, this message translates to:
  /// **'You can change this later'**
  String get permChangeLaterTitle;

  /// No description provided for @permChangeLaterText.
  ///
  /// In en, this message translates to:
  /// **'In your phone\'s settings. Notifications are asked when you turn on a reminder.'**
  String get permChangeLaterText;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get dateOfBirth;

  /// No description provided for @aboutYouSection.
  ///
  /// In en, this message translates to:
  /// **'ABOUT YOU'**
  String get aboutYouSection;

  /// No description provided for @aboutYouTitle.
  ///
  /// In en, this message translates to:
  /// **'A little about you'**
  String get aboutYouTitle;

  /// No description provided for @aboutYouDescription.
  ///
  /// In en, this message translates to:
  /// **'Your name comes from Google. Everything else is optional.'**
  String get aboutYouDescription;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name *'**
  String get nameRequired;

  /// No description provided for @nameHint.
  ///
  /// In en, this message translates to:
  /// **'Your preferred name'**
  String get nameHint;

  /// No description provided for @nameFromGoogle.
  ///
  /// In en, this message translates to:
  /// **'From your Google account. You can change it.'**
  String get nameFromGoogle;

  /// No description provided for @dateOfBirthOptional.
  ///
  /// In en, this message translates to:
  /// **'Date of birth (optional)'**
  String get dateOfBirthOptional;

  /// No description provided for @dateHint.
  ///
  /// In en, this message translates to:
  /// **'DD / MM / YYYY'**
  String get dateHint;

  /// No description provided for @sexOptional.
  ///
  /// In en, this message translates to:
  /// **'Sex (optional)'**
  String get sexOptional;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @heightOptional.
  ///
  /// In en, this message translates to:
  /// **'Height (optional)'**
  String get heightOptional;

  /// No description provided for @weightOptional.
  ///
  /// In en, this message translates to:
  /// **'Weight (optional)'**
  String get weightOptional;

  /// No description provided for @shareComfortableTitle.
  ///
  /// In en, this message translates to:
  /// **'Only share what is comfortable'**
  String get shareComfortableTitle;

  /// No description provided for @shareComfortableText.
  ///
  /// In en, this message translates to:
  /// **'You can add health details later.'**
  String get shareComfortableText;

  /// No description provided for @homeSection.
  ///
  /// In en, this message translates to:
  /// **'HOME LOCATION'**
  String get homeSection;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Where is home?'**
  String get homeTitle;

  /// No description provided for @homeDescription.
  ///
  /// In en, this message translates to:
  /// **'Used to find doctors near home when your location is off.'**
  String get homeDescription;

  /// No description provided for @saveHomeAddress.
  ///
  /// In en, this message translates to:
  /// **'Save home address'**
  String get saveHomeAddress;

  /// No description provided for @bloodType.
  ///
  /// In en, this message translates to:
  /// **'Blood type'**
  String get bloodType;

  /// No description provided for @dontKnow.
  ///
  /// In en, this message translates to:
  /// **'I don\'t know'**
  String get dontKnow;

  /// No description provided for @medicalSection.
  ///
  /// In en, this message translates to:
  /// **'MEDICAL CARD'**
  String get medicalSection;

  /// No description provided for @medBasicsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your medical card'**
  String get medBasicsTitle;

  /// No description provided for @medBasicsDescription.
  ///
  /// In en, this message translates to:
  /// **'Useful in an emergency and to find the right doctor. All optional.'**
  String get medBasicsDescription;

  /// No description provided for @selectBloodType.
  ///
  /// In en, this message translates to:
  /// **'Select blood type'**
  String get selectBloodType;

  /// No description provided for @healthInsurance.
  ///
  /// In en, this message translates to:
  /// **'Health insurance'**
  String get healthInsurance;

  /// No description provided for @otherInsurer.
  ///
  /// In en, this message translates to:
  /// **'Other insurer'**
  String get otherInsurer;

  /// No description provided for @otherInsurerHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. a foreign insurer'**
  String get otherInsurerHint;

  /// No description provided for @gpName.
  ///
  /// In en, this message translates to:
  /// **'GP name'**
  String get gpName;

  /// No description provided for @gpNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your general practitioner'**
  String get gpNameHint;

  /// No description provided for @gpPhone.
  ///
  /// In en, this message translates to:
  /// **'GP phone'**
  String get gpPhone;

  /// No description provided for @privateMedicalTitle.
  ///
  /// In en, this message translates to:
  /// **'Private medical information'**
  String get privateMedicalTitle;

  /// No description provided for @privateMedicalText.
  ///
  /// In en, this message translates to:
  /// **'Stored on this phone. Edit or remove these details anytime.'**
  String get privateMedicalText;

  /// No description provided for @expectedDueDate.
  ///
  /// In en, this message translates to:
  /// **'Expected due date'**
  String get expectedDueDate;

  /// No description provided for @medDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'A few more details'**
  String get medDetailsTitle;

  /// No description provided for @medDetailsDescription.
  ///
  /// In en, this message translates to:
  /// **'Answer only what applies to you.'**
  String get medDetailsDescription;

  /// No description provided for @arePregnant.
  ///
  /// In en, this message translates to:
  /// **'Are you pregnant?'**
  String get arePregnant;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @expectedDueDateRequired.
  ///
  /// In en, this message translates to:
  /// **'Expected due date *'**
  String get expectedDueDateRequired;

  /// No description provided for @chooseDate.
  ///
  /// In en, this message translates to:
  /// **'Choose a date'**
  String get chooseDate;

  /// No description provided for @dueDateHelper.
  ///
  /// In en, this message translates to:
  /// **'Required if Yes. Hidden after this date.'**
  String get dueDateHelper;

  /// No description provided for @stepFreeAccess.
  ///
  /// In en, this message translates to:
  /// **'Step-free access'**
  String get stepFreeAccess;

  /// No description provided for @stepFreeText.
  ///
  /// In en, this message translates to:
  /// **'Wheelchair or stroller. Used to filter places.'**
  String get stepFreeText;

  /// No description provided for @notesOptional.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get notesOptional;

  /// No description provided for @notesHint.
  ///
  /// In en, this message translates to:
  /// **'Anything else doctors should know'**
  String get notesHint;

  /// No description provided for @categoryMedication.
  ///
  /// In en, this message translates to:
  /// **'Medication'**
  String get categoryMedication;

  /// No description provided for @categoryFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get categoryFood;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'Health history'**
  String get historyTitle;

  /// No description provided for @historyDescription.
  ///
  /// In en, this message translates to:
  /// **'Add what you know. Each entry opens a short form.'**
  String get historyDescription;

  /// No description provided for @chronicConditions.
  ///
  /// In en, this message translates to:
  /// **'Chronic conditions'**
  String get chronicConditions;

  /// No description provided for @sinceYear.
  ///
  /// In en, this message translates to:
  /// **'Since {year}'**
  String sinceYear(int year);

  /// No description provided for @addCondition.
  ///
  /// In en, this message translates to:
  /// **'Add condition'**
  String get addCondition;

  /// No description provided for @allergiesIntolerances.
  ///
  /// In en, this message translates to:
  /// **'Allergies and intolerances'**
  String get allergiesIntolerances;

  /// No description provided for @allergy.
  ///
  /// In en, this message translates to:
  /// **'Allergy'**
  String get allergy;

  /// No description provided for @intolerance.
  ///
  /// In en, this message translates to:
  /// **'Intolerance'**
  String get intolerance;

  /// No description provided for @addAllergy.
  ///
  /// In en, this message translates to:
  /// **'Add allergy or intolerance'**
  String get addAllergy;

  /// No description provided for @implantsTitle.
  ///
  /// In en, this message translates to:
  /// **'Implants and surgeries'**
  String get implantsTitle;

  /// No description provided for @implantsDescription.
  ///
  /// In en, this message translates to:
  /// **'Devices and past operations doctors should know about.'**
  String get implantsDescription;

  /// No description provided for @implantsDevices.
  ///
  /// In en, this message translates to:
  /// **'Implants and devices'**
  String get implantsDevices;

  /// No description provided for @addImplant.
  ///
  /// In en, this message translates to:
  /// **'Add implant'**
  String get addImplant;

  /// No description provided for @pastSurgeries.
  ///
  /// In en, this message translates to:
  /// **'Past surgeries'**
  String get pastSurgeries;

  /// No description provided for @addSurgery.
  ///
  /// In en, this message translates to:
  /// **'Add surgery'**
  String get addSurgery;

  /// No description provided for @emergencyContacts.
  ///
  /// In en, this message translates to:
  /// **'Emergency contacts'**
  String get emergencyContacts;

  /// No description provided for @emergencyDescription.
  ///
  /// In en, this message translates to:
  /// **'People to call if something happens to you.'**
  String get emergencyDescription;

  /// No description provided for @contacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get contacts;

  /// No description provided for @primary.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get primary;

  /// No description provided for @addContact.
  ///
  /// In en, this message translates to:
  /// **'Add contact'**
  String get addContact;

  /// No description provided for @shownOnCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Shown on your medical card'**
  String get shownOnCardTitle;

  /// No description provided for @shownOnCardText.
  ///
  /// In en, this message translates to:
  /// **'So others can call them in an emergency. One contact can be primary.'**
  String get shownOnCardText;

  /// No description provided for @preferencesSection.
  ///
  /// In en, this message translates to:
  /// **'PREFERENCES'**
  String get preferencesSection;

  /// No description provided for @prefTitle.
  ///
  /// In en, this message translates to:
  /// **'Make it yours'**
  String get prefTitle;

  /// No description provided for @prefDescription.
  ///
  /// In en, this message translates to:
  /// **'Reminders and privacy. Change them any time in Settings.'**
  String get prefDescription;

  /// No description provided for @medicationReminders.
  ///
  /// In en, this message translates to:
  /// **'Medication reminders'**
  String get medicationReminders;

  /// No description provided for @medicationRemindersText.
  ///
  /// In en, this message translates to:
  /// **'At the times of your schedule.'**
  String get medicationRemindersText;

  /// No description provided for @moodCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Mood check-in'**
  String get moodCheckIn;

  /// No description provided for @moodCheckInText.
  ///
  /// In en, this message translates to:
  /// **'A daily reminder to log your mood.'**
  String get moodCheckInText;

  /// No description provided for @privacyChoices.
  ///
  /// In en, this message translates to:
  /// **'Privacy choices'**
  String get privacyChoices;

  /// No description provided for @personalizeAi.
  ///
  /// In en, this message translates to:
  /// **'Personalize AI suggestions'**
  String get personalizeAi;

  /// No description provided for @personalizeAiText.
  ///
  /// In en, this message translates to:
  /// **'Shares your medical card with the assistant. Only if you choose. Off by default.'**
  String get personalizeAiText;

  /// No description provided for @choicesYoursTitle.
  ///
  /// In en, this message translates to:
  /// **'Your choices are always yours'**
  String get choicesYoursTitle;

  /// No description provided for @choicesYoursText.
  ///
  /// In en, this message translates to:
  /// **'Change these settings at any time.'**
  String get choicesYoursText;

  /// No description provided for @reviewMySetup.
  ///
  /// In en, this message translates to:
  /// **'Review my setup'**
  String get reviewMySetup;

  /// No description provided for @skippedTapToAdd.
  ///
  /// In en, this message translates to:
  /// **'Skipped · tap to add'**
  String get skippedTapToAdd;

  /// No description provided for @partsDone.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String partsDone(int done, int total);

  /// No description provided for @readyKicker.
  ///
  /// In en, this message translates to:
  /// **'READY'**
  String get readyKicker;

  /// No description provided for @yourSetup.
  ///
  /// In en, this message translates to:
  /// **'Your setup'**
  String get yourSetup;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @profileCreated.
  ///
  /// In en, this message translates to:
  /// **'Profile created'**
  String get profileCreated;

  /// No description provided for @aboutYou.
  ///
  /// In en, this message translates to:
  /// **'About you'**
  String get aboutYou;

  /// No description provided for @doneEditAnytime.
  ///
  /// In en, this message translates to:
  /// **'Done · Edit anytime'**
  String get doneEditAnytime;

  /// No description provided for @healthProfile.
  ///
  /// In en, this message translates to:
  /// **'Health profile'**
  String get healthProfile;

  /// No description provided for @optionalEditAnytime.
  ///
  /// In en, this message translates to:
  /// **'Optional · Edit anytime'**
  String get optionalEditAnytime;

  /// No description provided for @medications.
  ///
  /// In en, this message translates to:
  /// **'Medications'**
  String get medications;

  /// No description provided for @addMedicinesAnytime.
  ///
  /// In en, this message translates to:
  /// **'Add medicines anytime'**
  String get addMedicinesAnytime;

  /// No description provided for @reminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get reminders;

  /// No description provided for @readyWhenEnabled.
  ///
  /// In en, this message translates to:
  /// **'Ready when enabled'**
  String get readyWhenEnabled;

  /// No description provided for @permissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get permissions;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @tapPartToChange.
  ///
  /// In en, this message translates to:
  /// **'Tap a part to change it. Edit your information anytime in Profile.'**
  String get tapPartToChange;

  /// No description provided for @openApp.
  ///
  /// In en, this message translates to:
  /// **'Open HealthFinder'**
  String get openApp;

  /// No description provided for @revisitSettings.
  ///
  /// In en, this message translates to:
  /// **'You can always revisit Settings.'**
  String get revisitSettings;

  /// No description provided for @setupComplete.
  ///
  /// In en, this message translates to:
  /// **'SETUP COMPLETE'**
  String get setupComplete;

  /// No description provided for @allSet.
  ///
  /// In en, this message translates to:
  /// **'You\'re all set!'**
  String get allSet;

  /// No description provided for @profileReady.
  ///
  /// In en, this message translates to:
  /// **'Your profile is ready.\nEdit any detail anytime.'**
  String get profileReady;

  /// No description provided for @oneStepAtATime.
  ///
  /// In en, this message translates to:
  /// **'Your health, one step at a time.'**
  String get oneStepAtATime;

  /// No description provided for @addConditionTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a condition'**
  String get addConditionTitle;

  /// No description provided for @editCondition.
  ///
  /// In en, this message translates to:
  /// **'Edit condition'**
  String get editCondition;

  /// No description provided for @conditionHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Asthma'**
  String get conditionHint;

  /// No description provided for @sinceYearOptional.
  ///
  /// In en, this message translates to:
  /// **'Since (year, optional)'**
  String get sinceYearOptional;

  /// No description provided for @exampleValue.
  ///
  /// In en, this message translates to:
  /// **'e.g. {value}'**
  String exampleValue(String value);

  /// No description provided for @noteOptional.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get noteOptional;

  /// No description provided for @addAllergyTitle.
  ///
  /// In en, this message translates to:
  /// **'Add an allergy or intolerance'**
  String get addAllergyTitle;

  /// No description provided for @editAllergy.
  ///
  /// In en, this message translates to:
  /// **'Edit allergy'**
  String get editAllergy;

  /// No description provided for @allergyHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Penicillin, lactose'**
  String get allergyHint;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @reactionOptional.
  ///
  /// In en, this message translates to:
  /// **'Reaction (optional)'**
  String get reactionOptional;

  /// No description provided for @reactionHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. rash, swelling'**
  String get reactionHint;

  /// No description provided for @allergyNote.
  ///
  /// In en, this message translates to:
  /// **'An allergy can cause a severe reaction; an intolerance cannot.'**
  String get allergyNote;

  /// No description provided for @addImplantTitle.
  ///
  /// In en, this message translates to:
  /// **'Add an implant or device'**
  String get addImplantTitle;

  /// No description provided for @editImplant.
  ///
  /// In en, this message translates to:
  /// **'Edit implant'**
  String get editImplant;

  /// No description provided for @implantHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Pacemaker, insulin pump'**
  String get implantHint;

  /// No description provided for @addSurgeryTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a surgery'**
  String get addSurgeryTitle;

  /// No description provided for @editSurgery.
  ///
  /// In en, this message translates to:
  /// **'Edit surgery'**
  String get editSurgery;

  /// No description provided for @surgeryHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Appendectomy'**
  String get surgeryHint;

  /// No description provided for @yearOptional.
  ///
  /// In en, this message translates to:
  /// **'Year (optional)'**
  String get yearOptional;

  /// No description provided for @addContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Add an emergency contact'**
  String get addContactTitle;

  /// No description provided for @editContact.
  ///
  /// In en, this message translates to:
  /// **'Edit contact'**
  String get editContact;

  /// No description provided for @relationOptional.
  ///
  /// In en, this message translates to:
  /// **'Relation (optional)'**
  String get relationOptional;

  /// No description provided for @relationHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Mother'**
  String get relationHint;

  /// No description provided for @phoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone *'**
  String get phoneRequired;

  /// No description provided for @primaryContact.
  ///
  /// In en, this message translates to:
  /// **'Primary contact'**
  String get primaryContact;

  /// No description provided for @deleteEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this entry?'**
  String get deleteEntryTitle;

  /// No description provided for @deleteEntryText.
  ///
  /// In en, this message translates to:
  /// **'It is removed from your medical card.'**
  String get deleteEntryText;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @findingAddress.
  ///
  /// In en, this message translates to:
  /// **'Finding the address…'**
  String get findingAddress;

  /// No description provided for @moveMapHint.
  ///
  /// In en, this message translates to:
  /// **'Move the map so the pin is on your home, or use your current location.'**
  String get moveMapHint;

  /// No description provided for @useCurrentLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my current location'**
  String get useCurrentLocation;

  /// No description provided for @homeAddress.
  ///
  /// In en, this message translates to:
  /// **'Home address'**
  String get homeAddress;

  /// No description provided for @removeHomeAddress.
  ///
  /// In en, this message translates to:
  /// **'Remove home address'**
  String get removeHomeAddress;

  /// No description provided for @accessAllowed.
  ///
  /// In en, this message translates to:
  /// **'Location access: allowed'**
  String get accessAllowed;

  /// No description provided for @accessNotAsked.
  ///
  /// In en, this message translates to:
  /// **'Location access: not allowed yet. The app asks when you use it.'**
  String get accessNotAsked;

  /// No description provided for @accessBlocked.
  ///
  /// In en, this message translates to:
  /// **'Location access: blocked'**
  String get accessBlocked;

  /// No description provided for @locationOff.
  ///
  /// In en, this message translates to:
  /// **'Location is off on this device'**
  String get locationOff;

  /// No description provided for @medicalCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Medical card'**
  String get medicalCardTitle;

  /// No description provided for @remindersPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Reminders & privacy'**
  String get remindersPrivacy;

  /// No description provided for @signedIn.
  ///
  /// In en, this message translates to:
  /// **'Signed in'**
  String get signedIn;

  /// No description provided for @partsShort.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String partsShort(int done, int total);

  /// No description provided for @skipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get skipped;

  /// No description provided for @comesLater.
  ///
  /// In en, this message translates to:
  /// **'Comes later'**
  String get comesLater;

  /// No description provided for @skippedList.
  ///
  /// In en, this message translates to:
  /// **'Skipped: {names}'**
  String skippedList(String names);

  /// No description provided for @tapToSetUp.
  ///
  /// In en, this message translates to:
  /// **'Tap to set it up now'**
  String get tapToSetUp;

  /// No description provided for @legendSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped · tap a section to finish it'**
  String get legendSkipped;

  /// No description provided for @partPermissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get partPermissions;

  /// No description provided for @partPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get partPersonal;

  /// No description provided for @partHome.
  ///
  /// In en, this message translates to:
  /// **'Home location'**
  String get partHome;

  /// No description provided for @partMedicalBasics.
  ///
  /// In en, this message translates to:
  /// **'Basics'**
  String get partMedicalBasics;

  /// No description provided for @partMedicalDetails.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy & access'**
  String get partMedicalDetails;

  /// No description provided for @partHealthHistory.
  ///
  /// In en, this message translates to:
  /// **'Health history'**
  String get partHealthHistory;

  /// No description provided for @partImplants.
  ///
  /// In en, this message translates to:
  /// **'Implants & surgeries'**
  String get partImplants;

  /// No description provided for @partContacts.
  ///
  /// In en, this message translates to:
  /// **'Emergency contacts'**
  String get partContacts;

  /// No description provided for @partPreferences.
  ///
  /// In en, this message translates to:
  /// **'Reminders & privacy'**
  String get partPreferences;

  /// No description provided for @permTurnOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn it off in the phone settings'**
  String get permTurnOffTitle;

  /// No description provided for @permTurnOffText.
  ///
  /// In en, this message translates to:
  /// **'HealthFinder can\'t take a permission back by itself. In the phone settings open Permissions → {name} and choose Don\'t allow.'**
  String permTurnOffText(String name);

  /// No description provided for @permBlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'{name} is blocked'**
  String permBlockedTitle(String name);

  /// No description provided for @permBlockedText.
  ///
  /// In en, this message translates to:
  /// **'Android won\'t ask again. In the phone settings open Permissions → {name} and allow it.'**
  String permBlockedText(String name);

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;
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
