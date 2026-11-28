// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get back => 'Back';

  @override
  String get skipForNow => 'Skip for now';

  @override
  String get continueLabel => 'Continue';

  @override
  String get finishSetupLater => 'Finish setup later';

  @override
  String stepOfTotal(int number, int total) {
    return 'STEP $number OF $total';
  }

  @override
  String stepOfTotalA11y(int number, int total) {
    return 'Step $number of $total';
  }

  @override
  String stepKicker(int number, String name) {
    return 'STEP $number  •  $name';
  }

  @override
  String get updateLater => 'You can update this information later.';

  @override
  String get addNameToContinue => 'Add your name to continue.';

  @override
  String get useAnotherAccountTitle => 'Use another account?';

  @override
  String get useAnotherAccountText =>
      'You will be signed out. What you entered so far stays with this account.';

  @override
  String get stay => 'Stay';

  @override
  String get signOut => 'Sign out';

  @override
  String get couldNotSave => 'Could not save. Please try again.';

  @override
  String get settings => 'Settings';

  @override
  String get preferredLanguage => 'Preferred language';

  @override
  String get language => 'Language';

  @override
  String get welcomeKicker => 'WELCOME';

  @override
  String get introTitle => 'Health, made simpler.';

  @override
  String get introSubtitle =>
      'Find care, manage medication and\nkeep your health notes together.';

  @override
  String get introCareTitle => 'Find the right care';

  @override
  String get introCareText => 'Explore clinics and get guidance nearby.';

  @override
  String get introMedsTitle => 'Remember your medication';

  @override
  String get introMedsText => 'Daily schedules and optional reminders.';

  @override
  String get introSetupHint => 'Set up your profile in a few simple steps.';

  @override
  String get getStarted => 'Get started';

  @override
  String get haveAccountLogIn => 'Already have an account? Log in';

  @override
  String get somethingWentWrong => 'Something went wrong. Please try again.';

  @override
  String get accountSection => 'ACCOUNT';

  @override
  String get loginTitle => 'Sign in to HealthFinder';

  @override
  String get loginDescription =>
      'Use your Google account. No new password to remember.';

  @override
  String get signOutAnyTime => 'You can sign out at any time in Settings.';

  @override
  String get whatAppGetsTitle => 'What HealthFinder gets';

  @override
  String get whatAppGetsText =>
      'Your name and email, to create your profile. Nothing else from your Google account.';

  @override
  String get consentStart => 'I agree to the ';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get consentMiddle => ' and have read the ';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get consentEnd => '.';

  @override
  String get healthStaysOnPhone => 'Your health details stay on this phone.';

  @override
  String get tickToContinue => 'Tick the box above to continue.';

  @override
  String get signingIn => 'Signing in…';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String finishSetupChip(int count) {
    return 'Finish setup · $count';
  }

  @override
  String finishSetupA11y(int count) {
    return 'Finish setting up your profile, steps left: $count';
  }

  @override
  String get permLocation => 'Location';

  @override
  String get permMicrophone => 'Microphone';

  @override
  String permBlocked(String names) {
    return 'HealthFinder has no access to: $names. You can allow it in the phone settings.';
  }

  @override
  String get permissionsSection => 'PERMISSIONS';

  @override
  String get permTitle => 'Allow what helps you';

  @override
  String get permDescription =>
      'Each one is optional. Your phone asks you to confirm it.';

  @override
  String get permAllowed => 'Allowed. Tap to change it in your phone settings.';

  @override
  String get permLocationBlocked =>
      'Blocked in your phone settings. Tap to open them.';

  @override
  String get permLocationText =>
      'Find doctors near you. Only while you use the app.';

  @override
  String get permMicrophoneText => 'Ask your questions by voice.';

  @override
  String get permChangeLaterTitle => 'You can change this later';

  @override
  String get permChangeLaterText =>
      'In your phone\'s settings. Notifications are asked when you turn on a reminder.';

  @override
  String get dateOfBirth => 'Date of birth';

  @override
  String get aboutYouSection => 'ABOUT YOU';

  @override
  String get aboutYouTitle => 'A little about you';

  @override
  String get aboutYouDescription =>
      'Your name comes from Google. Everything else is optional.';

  @override
  String get nameRequired => 'Name *';

  @override
  String get nameHint => 'Your preferred name';

  @override
  String get nameFromGoogle => 'From your Google account. You can change it.';

  @override
  String get dateOfBirthOptional => 'Date of birth (optional)';

  @override
  String get dateHint => 'DD / MM / YYYY';

  @override
  String get sexOptional => 'Sex (optional)';

  @override
  String get female => 'Female';

  @override
  String get male => 'Male';

  @override
  String get other => 'Other';

  @override
  String get heightOptional => 'Height (optional)';

  @override
  String get weightOptional => 'Weight (optional)';

  @override
  String get shareComfortableTitle => 'Only share what is comfortable';

  @override
  String get shareComfortableText => 'You can add health details later.';

  @override
  String get homeSection => 'HOME LOCATION';

  @override
  String get homeTitle => 'Where is home?';

  @override
  String get homeDescription =>
      'Used to find doctors near home when your location is off.';

  @override
  String get saveHomeAddress => 'Save home address';

  @override
  String get bloodType => 'Blood type';

  @override
  String get dontKnow => 'I don\'t know';

  @override
  String get medicalSection => 'MEDICAL CARD';

  @override
  String get medBasicsTitle => 'Your medical card';

  @override
  String get medBasicsDescription =>
      'Useful in an emergency and to find the right doctor. All optional.';

  @override
  String get selectBloodType => 'Select blood type';

  @override
  String get healthInsurance => 'Health insurance';

  @override
  String get otherInsurer => 'Other insurer';

  @override
  String get otherInsurerHint => 'e.g. a foreign insurer';

  @override
  String get gpName => 'GP name';

  @override
  String get gpNameHint => 'Your general practitioner';

  @override
  String get gpPhone => 'GP phone';

  @override
  String get privateMedicalTitle => 'Private medical information';

  @override
  String get privateMedicalText =>
      'Stored on this phone. Edit or remove these details anytime.';

  @override
  String get expectedDueDate => 'Expected due date';

  @override
  String get medDetailsTitle => 'A few more details';

  @override
  String get medDetailsDescription => 'Answer only what applies to you.';

  @override
  String get arePregnant => 'Are you pregnant?';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get expectedDueDateRequired => 'Expected due date *';

  @override
  String get chooseDate => 'Choose a date';

  @override
  String get dueDateHelper => 'Required if Yes. Hidden after this date.';

  @override
  String get stepFreeAccess => 'Step-free access';

  @override
  String get stepFreeText => 'Wheelchair or stroller. Used to filter places.';

  @override
  String get notesOptional => 'Notes (optional)';

  @override
  String get notesHint => 'Anything else doctors should know';

  @override
  String get categoryMedication => 'Medication';

  @override
  String get categoryFood => 'Food';

  @override
  String get historyTitle => 'Health history';

  @override
  String get historyDescription =>
      'Add what you know. Each entry opens a short form.';

  @override
  String get chronicConditions => 'Chronic conditions';

  @override
  String sinceYear(int year) {
    return 'Since $year';
  }

  @override
  String get addCondition => 'Add condition';

  @override
  String get allergiesIntolerances => 'Allergies and intolerances';

  @override
  String get allergy => 'Allergy';

  @override
  String get intolerance => 'Intolerance';

  @override
  String get addAllergy => 'Add allergy or intolerance';

  @override
  String get implantsTitle => 'Implants and surgeries';

  @override
  String get implantsDescription =>
      'Devices and past operations doctors should know about.';

  @override
  String get implantsDevices => 'Implants and devices';

  @override
  String get addImplant => 'Add implant';

  @override
  String get pastSurgeries => 'Past surgeries';

  @override
  String get addSurgery => 'Add surgery';

  @override
  String get emergencyContacts => 'Emergency contacts';

  @override
  String get emergencyDescription =>
      'People to call if something happens to you.';

  @override
  String get contacts => 'Contacts';

  @override
  String get primary => 'Primary';

  @override
  String get addContact => 'Add contact';

  @override
  String get shownOnCardTitle => 'Shown on your medical card';

  @override
  String get shownOnCardText =>
      'So others can call them in an emergency. One contact can be primary.';

  @override
  String get preferencesSection => 'PREFERENCES';

  @override
  String get prefTitle => 'Make it yours';

  @override
  String get prefDescription =>
      'Reminders and privacy. Change them any time in Settings.';

  @override
  String get medicationReminders => 'Medication reminders';

  @override
  String get medicationRemindersText => 'At the times of your schedule.';

  @override
  String get moodCheckIn => 'Mood check-in';

  @override
  String get moodCheckInText => 'A daily reminder to log your mood.';

  @override
  String get privacyChoices => 'Privacy choices';

  @override
  String get personalizeAi => 'Personalize AI suggestions';

  @override
  String get personalizeAiText =>
      'Shares your medical card with the assistant. Only if you choose. Off by default.';

  @override
  String get choicesYoursTitle => 'Your choices are always yours';

  @override
  String get choicesYoursText => 'Change these settings at any time.';

  @override
  String get reviewMySetup => 'Review my setup';

  @override
  String get skippedTapToAdd => 'Skipped · tap to add';

  @override
  String partsDone(int done, int total) {
    return '$done of $total done';
  }

  @override
  String get readyKicker => 'READY';

  @override
  String get yourSetup => 'Your setup';

  @override
  String get account => 'Account';

  @override
  String get profileCreated => 'Profile created';

  @override
  String get aboutYou => 'About you';

  @override
  String get doneEditAnytime => 'Done · Edit anytime';

  @override
  String get healthProfile => 'Health profile';

  @override
  String get optionalEditAnytime => 'Optional · Edit anytime';

  @override
  String get medications => 'Medications';

  @override
  String get addMedicinesAnytime => 'Add medicines anytime';

  @override
  String get reminders => 'Reminders';

  @override
  String get readyWhenEnabled => 'Ready when enabled';

  @override
  String get permissions => 'Permissions';

  @override
  String get done => 'Done';

  @override
  String get tapPartToChange =>
      'Tap a part to change it. Edit your information anytime in Profile.';

  @override
  String get openApp => 'Open HealthFinder';

  @override
  String get revisitSettings => 'You can always revisit Settings.';

  @override
  String get setupComplete => 'SETUP COMPLETE';

  @override
  String get allSet => 'You\'re all set!';

  @override
  String get profileReady => 'Your profile is ready.\nEdit any detail anytime.';

  @override
  String get oneStepAtATime => 'Your health, one step at a time.';

  @override
  String get addConditionTitle => 'Add a condition';

  @override
  String get editCondition => 'Edit condition';

  @override
  String get conditionHint => 'e.g. Asthma';

  @override
  String get sinceYearOptional => 'Since (year, optional)';

  @override
  String exampleValue(String value) {
    return 'e.g. $value';
  }

  @override
  String get noteOptional => 'Note (optional)';

  @override
  String get addAllergyTitle => 'Add an allergy or intolerance';

  @override
  String get editAllergy => 'Edit allergy';

  @override
  String get allergyHint => 'e.g. Penicillin, lactose';

  @override
  String get type => 'Type';

  @override
  String get category => 'Category';

  @override
  String get reactionOptional => 'Reaction (optional)';

  @override
  String get reactionHint => 'e.g. rash, swelling';

  @override
  String get allergyNote =>
      'An allergy can cause a severe reaction; an intolerance cannot.';

  @override
  String get addImplantTitle => 'Add an implant or device';

  @override
  String get editImplant => 'Edit implant';

  @override
  String get implantHint => 'e.g. Pacemaker, insulin pump';

  @override
  String get addSurgeryTitle => 'Add a surgery';

  @override
  String get editSurgery => 'Edit surgery';

  @override
  String get surgeryHint => 'e.g. Appendectomy';

  @override
  String get yearOptional => 'Year (optional)';

  @override
  String get addContactTitle => 'Add an emergency contact';

  @override
  String get editContact => 'Edit contact';

  @override
  String get relationOptional => 'Relation (optional)';

  @override
  String get relationHint => 'e.g. Mother';

  @override
  String get phoneRequired => 'Phone *';

  @override
  String get primaryContact => 'Primary contact';

  @override
  String get deleteEntryTitle => 'Delete this entry?';

  @override
  String get deleteEntryText => 'It is removed from your medical card.';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get save => 'Save';

  @override
  String get findingAddress => 'Finding the address…';

  @override
  String get moveMapHint =>
      'Move the map so the pin is on your home, or use your current location.';

  @override
  String get useCurrentLocation => 'Use my current location';

  @override
  String get homeAddress => 'Home address';

  @override
  String get removeHomeAddress => 'Remove home address';

  @override
  String get accessAllowed => 'Location access: allowed';

  @override
  String get accessNotAsked =>
      'Location access: not allowed yet. The app asks when you use it.';

  @override
  String get accessBlocked => 'Location access: blocked';

  @override
  String get locationOff => 'Location is off on this device';

  @override
  String get medicalCardTitle => 'Medical card';

  @override
  String get remindersPrivacy => 'Reminders & privacy';

  @override
  String get signedIn => 'Signed in';

  @override
  String partsShort(int done, int total) {
    return '$done of $total';
  }

  @override
  String get skipped => 'Skipped';

  @override
  String get comesLater => 'Comes later';

  @override
  String skippedList(String names) {
    return 'Skipped: $names';
  }

  @override
  String get tapToSetUp => 'Tap to set it up now';

  @override
  String get legendSkipped => 'Skipped · tap a section to finish it';

  @override
  String get partPermissions => 'Permissions';

  @override
  String get partPersonal => 'Personal details';

  @override
  String get partHome => 'Home location';

  @override
  String get partMedicalBasics => 'Basics';

  @override
  String get partMedicalDetails => 'Pregnancy & access';

  @override
  String get partHealthHistory => 'Health history';

  @override
  String get partImplants => 'Implants & surgeries';

  @override
  String get partContacts => 'Emergency contacts';

  @override
  String get partPreferences => 'Reminders & privacy';

  @override
  String get permTurnOffTitle => 'Turn it off in the phone settings';

  @override
  String permTurnOffText(String name) {
    return 'HealthFinder can\'t take a permission back by itself. In the phone settings open Permissions → $name and choose Don\'t allow.';
  }

  @override
  String permBlockedTitle(String name) {
    return '$name is blocked';
  }

  @override
  String permBlockedText(String name) {
    return 'Android won\'t ask again. In the phone settings open Permissions → $name and allow it.';
  }

  @override
  String get openSettings => 'Open settings';
}
