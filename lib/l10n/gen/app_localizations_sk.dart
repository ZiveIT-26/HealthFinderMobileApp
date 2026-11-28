// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get back => 'Späť';

  @override
  String get skipForNow => 'Zatiaľ preskočiť';

  @override
  String get continueLabel => 'Pokračovať';

  @override
  String get finishSetupLater => 'Dokončiť nastavenie neskôr';

  @override
  String stepOfTotal(int number, int total) {
    return 'KROK $number Z $total';
  }

  @override
  String stepOfTotalA11y(int number, int total) {
    return 'Krok $number z $total';
  }

  @override
  String stepKicker(int number, String name) {
    return 'KROK $number  •  $name';
  }

  @override
  String get updateLater => 'Tieto údaje môžete neskôr zmeniť.';

  @override
  String get addNameToContinue => 'Ak chcete pokračovať, zadajte svoje meno.';

  @override
  String get useAnotherAccountTitle => 'Použiť iný účet?';

  @override
  String get useAnotherAccountText =>
      'Budete odhlásení. Doteraz zadané údaje zostanú pri tomto účte.';

  @override
  String get stay => 'Zostať';

  @override
  String get signOut => 'Odhlásiť sa';

  @override
  String get couldNotSave => 'Nepodarilo sa uložiť. Skúste to znova.';

  @override
  String get settings => 'Nastavenia';

  @override
  String get preferredLanguage => 'Preferovaný jazyk';

  @override
  String get language => 'Jazyk';

  @override
  String get welcomeKicker => 'VITAJTE';

  @override
  String get introTitle => 'Zdravie jednoduchšie.';

  @override
  String get introSubtitle =>
      'Nájdite starostlivosť, spravujte lieky\na majte zdravotné poznámky na jednom mieste.';

  @override
  String get introCareTitle => 'Nájdite správnu starostlivosť';

  @override
  String get introCareText => 'Prezrite si ambulancie a získajte radu v okolí.';

  @override
  String get introMedsTitle => 'Nezabudnite na lieky';

  @override
  String get introMedsText => 'Denné rozpisy a voliteľné pripomienky.';

  @override
  String get introSetupHint =>
      'Nastavte si profil v niekoľkých jednoduchých krokoch.';

  @override
  String get getStarted => 'Začať';

  @override
  String get haveAccountLogIn => 'Už máte účet? Prihláste sa';

  @override
  String get somethingWentWrong => 'Niečo sa pokazilo. Skúste to znova.';

  @override
  String get accountSection => 'ÚČET';

  @override
  String get loginTitle => 'Prihláste sa do HealthFinder';

  @override
  String get loginDescription =>
      'Použite svoj účet Google. Žiadne nové heslo na zapamätanie.';

  @override
  String get signOutAnyTime => 'Odhlásiť sa môžete kedykoľvek v Nastaveniach.';

  @override
  String get whatAppGetsTitle => 'Čo HealthFinder získa';

  @override
  String get whatAppGetsText =>
      'Vaše meno a e-mail na vytvorenie profilu. Nič iné z vášho účtu Google.';

  @override
  String get consentStart => 'Súhlasím s ';

  @override
  String get termsOfService => 'Podmienkami používania';

  @override
  String get consentMiddle => ' a prečítal(a) som si ';

  @override
  String get privacyPolicy => 'Zásady ochrany osobných údajov';

  @override
  String get consentEnd => '.';

  @override
  String get healthStaysOnPhone =>
      'Vaše zdravotné údaje zostávajú v tomto telefóne.';

  @override
  String get tickToContinue =>
      'Ak chcete pokračovať, začiarknite políčko vyššie.';

  @override
  String get signingIn => 'Prihlasovanie…';

  @override
  String get continueWithGoogle => 'Pokračovať cez Google';

  @override
  String finishSetupChip(int count) {
    return 'Dokončiť nastavenie · $count';
  }

  @override
  String finishSetupA11y(int count) {
    return 'Dokončite nastavenie profilu, zostávajúce kroky: $count';
  }

  @override
  String get permLocation => 'Poloha';

  @override
  String get permMicrophone => 'Mikrofón';

  @override
  String permBlocked(String names) {
    return 'HealthFinder nemá prístup: $names. Povoliť ho môžete v nastaveniach telefónu.';
  }

  @override
  String get permissionsSection => 'POVOLENIA';

  @override
  String get permTitle => 'Povoľte, čo vám pomôže';

  @override
  String get permDescription =>
      'Každé je voliteľné. Telefón vás požiada o potvrdenie.';

  @override
  String get permAllowed =>
      'Povolené. Ťuknutím to zmeníte v nastaveniach telefónu.';

  @override
  String get permLocationBlocked =>
      'Zablokované v nastaveniach telefónu. Ťuknutím ich otvoríte.';

  @override
  String get permLocationText =>
      'Nájdite lekárov vo svojom okolí. Len keď aplikáciu používate.';

  @override
  String get permMicrophoneText => 'Pýtajte sa hlasom.';

  @override
  String get permChangeLaterTitle => 'Neskôr to môžete zmeniť';

  @override
  String get permChangeLaterText =>
      'V nastaveniach telefónu. O upozornenia vás požiadame, keď zapnete pripomienku.';

  @override
  String get dateOfBirth => 'Dátum narodenia';

  @override
  String get aboutYouSection => 'O VÁS';

  @override
  String get aboutYouTitle => 'Niečo o vás';

  @override
  String get aboutYouDescription =>
      'Meno pochádza z účtu Google. Všetko ostatné je voliteľné.';

  @override
  String get nameRequired => 'Meno *';

  @override
  String get nameHint => 'Ako vás máme oslovovať';

  @override
  String get nameFromGoogle => 'Z vášho účtu Google. Môžete ho zmeniť.';

  @override
  String get dateOfBirthOptional => 'Dátum narodenia (voliteľné)';

  @override
  String get dateHint => 'DD / MM / RRRR';

  @override
  String get sexOptional => 'Pohlavie (voliteľné)';

  @override
  String get female => 'Žena';

  @override
  String get male => 'Muž';

  @override
  String get other => 'Iné';

  @override
  String get heightOptional => 'Výška (voliteľné)';

  @override
  String get weightOptional => 'Hmotnosť (voliteľné)';

  @override
  String get shareComfortableTitle => 'Uveďte len to, s čím sa cítite pohodlne';

  @override
  String get shareComfortableText => 'Zdravotné údaje môžete doplniť neskôr.';

  @override
  String get homeSection => 'DOMOV';

  @override
  String get homeTitle => 'Kde je váš domov?';

  @override
  String get homeDescription =>
      'Pomôže nájsť lekárov blízko domova, keď máte polohu vypnutú.';

  @override
  String get saveHomeAddress => 'Uložiť adresu domova';

  @override
  String get bloodType => 'Krvná skupina';

  @override
  String get dontKnow => 'Neviem';

  @override
  String get medicalSection => 'ZDRAVOTNÁ KARTA';

  @override
  String get medBasicsTitle => 'Vaša zdravotná karta';

  @override
  String get medBasicsDescription =>
      'Užitočná v núdzi aj pri hľadaní správneho lekára. Všetko je voliteľné.';

  @override
  String get selectBloodType => 'Vyberte krvnú skupinu';

  @override
  String get healthInsurance => 'Zdravotná poisťovňa';

  @override
  String get otherInsurer => 'Iná poisťovňa';

  @override
  String get otherInsurerHint => 'napr. zahraničná poisťovňa';

  @override
  String get gpName => 'Všeobecný lekár';

  @override
  String get gpNameHint => 'Meno vášho všeobecného lekára';

  @override
  String get gpPhone => 'Telefón lekára';

  @override
  String get privateMedicalTitle => 'Súkromné zdravotné údaje';

  @override
  String get privateMedicalText =>
      'Uložené v tomto telefóne. Kedykoľvek ich môžete upraviť alebo odstrániť.';

  @override
  String get expectedDueDate => 'Predpokladaný termín pôrodu';

  @override
  String get medDetailsTitle => 'Ešte pár údajov';

  @override
  String get medDetailsDescription => 'Odpovedzte len na to, čo sa vás týka.';

  @override
  String get arePregnant => 'Ste tehotná?';

  @override
  String get yes => 'Áno';

  @override
  String get no => 'Nie';

  @override
  String get expectedDueDateRequired => 'Predpokladaný termín pôrodu *';

  @override
  String get chooseDate => 'Vyberte dátum';

  @override
  String get dueDateHelper =>
      'Povinné pri odpovedi Áno. Po tomto dátume sa skryje.';

  @override
  String get stepFreeAccess => 'Bezbariérový prístup';

  @override
  String get stepFreeText =>
      'Vozík alebo kočík. Použije sa pri filtrovaní miest.';

  @override
  String get notesOptional => 'Poznámky (voliteľné)';

  @override
  String get notesHint => 'Čokoľvek ďalšie, čo by mal lekár vedieť';

  @override
  String get categoryMedication => 'Lieky';

  @override
  String get categoryFood => 'Jedlo';

  @override
  String get historyTitle => 'Zdravotná história';

  @override
  String get historyDescription =>
      'Pridajte, čo viete. Každý záznam otvorí krátky formulár.';

  @override
  String get chronicConditions => 'Chronické ochorenia';

  @override
  String sinceYear(int year) {
    return 'Od roku $year';
  }

  @override
  String get addCondition => 'Pridať ochorenie';

  @override
  String get allergiesIntolerances => 'Alergie a intolerancie';

  @override
  String get allergy => 'Alergia';

  @override
  String get intolerance => 'Intolerancia';

  @override
  String get addAllergy => 'Pridať alergiu alebo intoleranciu';

  @override
  String get implantsTitle => 'Implantáty a operácie';

  @override
  String get implantsDescription =>
      'Pomôcky a prekonané operácie, o ktorých by mal lekár vedieť.';

  @override
  String get implantsDevices => 'Implantáty a pomôcky';

  @override
  String get addImplant => 'Pridať implantát';

  @override
  String get pastSurgeries => 'Prekonané operácie';

  @override
  String get addSurgery => 'Pridať operáciu';

  @override
  String get emergencyContacts => 'Núdzové kontakty';

  @override
  String get emergencyDescription =>
      'Ľudia, ktorým treba zavolať, ak sa vám niečo stane.';

  @override
  String get contacts => 'Kontakty';

  @override
  String get primary => 'Hlavný';

  @override
  String get addContact => 'Pridať kontakt';

  @override
  String get shownOnCardTitle => 'Zobrazené na zdravotnej karte';

  @override
  String get shownOnCardText =>
      'Aby ich iní mohli v núdzi kontaktovať. Jeden kontakt môže byť hlavný.';

  @override
  String get preferencesSection => 'PREDVOĽBY';

  @override
  String get prefTitle => 'Prispôsobte si to';

  @override
  String get prefDescription =>
      'Pripomienky a súkromie. V Nastaveniach ich môžete kedykoľvek zmeniť.';

  @override
  String get medicationReminders => 'Pripomienky liekov';

  @override
  String get medicationRemindersText => 'V časoch podľa vášho rozpisu.';

  @override
  String get moodCheckIn => 'Záznam nálady';

  @override
  String get moodCheckInText => 'Denná pripomienka na zaznamenanie nálady.';

  @override
  String get privacyChoices => 'Voľby súkromia';

  @override
  String get personalizeAi => 'Prispôsobiť návrhy AI';

  @override
  String get personalizeAiText =>
      'Zdieľa vašu zdravotnú kartu s asistentom. Len ak to zvolíte. Predvolene vypnuté.';

  @override
  String get choicesYoursTitle => 'Rozhodnutie je vždy na vás';

  @override
  String get choicesYoursText => 'Tieto nastavenia môžete kedykoľvek zmeniť.';

  @override
  String get reviewMySetup => 'Skontrolovať nastavenie';

  @override
  String get skippedTapToAdd => 'Preskočené · ťuknutím doplníte';

  @override
  String partsDone(int done, int total) {
    return 'Hotovo $done z $total';
  }

  @override
  String get readyKicker => 'HOTOVO';

  @override
  String get yourSetup => 'Vaše nastavenie';

  @override
  String get account => 'Účet';

  @override
  String get profileCreated => 'Profil vytvorený';

  @override
  String get aboutYou => 'O vás';

  @override
  String get doneEditAnytime => 'Hotovo · Upraviť kedykoľvek';

  @override
  String get healthProfile => 'Zdravotný profil';

  @override
  String get optionalEditAnytime => 'Voliteľné · Upraviť kedykoľvek';

  @override
  String get medications => 'Lieky';

  @override
  String get addMedicinesAnytime => 'Lieky pridáte kedykoľvek';

  @override
  String get reminders => 'Pripomienky';

  @override
  String get readyWhenEnabled => 'Pripravené po zapnutí';

  @override
  String get permissions => 'Povolenia';

  @override
  String get done => 'Hotovo';

  @override
  String get tapPartToChange =>
      'Ťuknutím na časť ju zmeníte. Údaje upravíte kedykoľvek v Profile.';

  @override
  String get openApp => 'Otvoriť HealthFinder';

  @override
  String get revisitSettings => 'Do Nastavení sa môžete kedykoľvek vrátiť.';

  @override
  String get setupComplete => 'NASTAVENIE DOKONČENÉ';

  @override
  String get allSet => 'Všetko je pripravené!';

  @override
  String get profileReady =>
      'Váš profil je pripravený.\nKaždý údaj môžete kedykoľvek upraviť.';

  @override
  String get oneStepAtATime => 'Vaše zdravie, krok za krokom.';

  @override
  String get addConditionTitle => 'Pridať ochorenie';

  @override
  String get editCondition => 'Upraviť ochorenie';

  @override
  String get conditionHint => 'napr. astma';

  @override
  String get sinceYearOptional => 'Od roku (voliteľné)';

  @override
  String exampleValue(String value) {
    return 'napr. $value';
  }

  @override
  String get noteOptional => 'Poznámka (voliteľné)';

  @override
  String get addAllergyTitle => 'Pridať alergiu alebo intoleranciu';

  @override
  String get editAllergy => 'Upraviť alergiu';

  @override
  String get allergyHint => 'napr. penicilín, laktóza';

  @override
  String get type => 'Typ';

  @override
  String get category => 'Kategória';

  @override
  String get reactionOptional => 'Reakcia (voliteľné)';

  @override
  String get reactionHint => 'napr. vyrážka, opuch';

  @override
  String get allergyNote =>
      'Alergia môže spôsobiť závažnú reakciu, intolerancia nie.';

  @override
  String get addImplantTitle => 'Pridať implantát alebo pomôcku';

  @override
  String get editImplant => 'Upraviť implantát';

  @override
  String get implantHint => 'napr. kardiostimulátor, inzulínová pumpa';

  @override
  String get addSurgeryTitle => 'Pridať operáciu';

  @override
  String get editSurgery => 'Upraviť operáciu';

  @override
  String get surgeryHint => 'napr. odstránenie slepého čreva';

  @override
  String get yearOptional => 'Rok (voliteľné)';

  @override
  String get addContactTitle => 'Pridať núdzový kontakt';

  @override
  String get editContact => 'Upraviť kontakt';

  @override
  String get relationOptional => 'Vzťah (voliteľné)';

  @override
  String get relationHint => 'napr. mama';

  @override
  String get phoneRequired => 'Telefón *';

  @override
  String get primaryContact => 'Hlavný kontakt';

  @override
  String get deleteEntryTitle => 'Odstrániť tento záznam?';

  @override
  String get deleteEntryText => 'Odstráni sa zo zdravotnej karty.';

  @override
  String get cancel => 'Zrušiť';

  @override
  String get delete => 'Odstrániť';

  @override
  String get save => 'Uložiť';

  @override
  String get findingAddress => 'Hľadá sa adresa…';

  @override
  String get moveMapHint =>
      'Posuňte mapu tak, aby bol špendlík na vašom domove, alebo použite aktuálnu polohu.';

  @override
  String get useCurrentLocation => 'Použiť moju aktuálnu polohu';

  @override
  String get homeAddress => 'Adresa domova';

  @override
  String get removeHomeAddress => 'Odstrániť adresu domova';

  @override
  String get accessAllowed => 'Prístup k polohe: povolený';

  @override
  String get accessNotAsked =>
      'Prístup k polohe: zatiaľ nepovolený. Aplikácia sa spýta, keď ju použijete.';

  @override
  String get accessBlocked => 'Prístup k polohe: zablokovaný';

  @override
  String get locationOff => 'Poloha je v tomto zariadení vypnutá';

  @override
  String get medicalCardTitle => 'Zdravotná karta';

  @override
  String get remindersPrivacy => 'Pripomienky a súkromie';

  @override
  String get signedIn => 'Prihlásený';

  @override
  String partsShort(int done, int total) {
    return '$done z $total';
  }

  @override
  String get skipped => 'Preskočené';

  @override
  String get comesLater => 'Príde neskôr';

  @override
  String skippedList(String names) {
    return 'Preskočené: $names';
  }

  @override
  String get tapToSetUp => 'Ťuknutím to nastavíte teraz';

  @override
  String get legendSkipped => 'Preskočené · ťuknutím na časť ju dokončíte';

  @override
  String get partPermissions => 'Povolenia';

  @override
  String get partPersonal => 'Osobné údaje';

  @override
  String get partHome => 'Domov';

  @override
  String get partMedicalBasics => 'Základné údaje';

  @override
  String get partMedicalDetails => 'Tehotenstvo a prístup';

  @override
  String get partHealthHistory => 'Zdravotná história';

  @override
  String get partImplants => 'Implantáty a operácie';

  @override
  String get partContacts => 'Núdzové kontakty';

  @override
  String get partPreferences => 'Pripomienky a súkromie';

  @override
  String get permTurnOffTitle => 'Vypnite to v nastaveniach telefónu';

  @override
  String permTurnOffText(String name) {
    return 'HealthFinder nemôže povolenie odobrať sám. V nastaveniach telefónu otvorte Povolenia → $name a zvoľte Nepovoliť.';
  }

  @override
  String permBlockedTitle(String name) {
    return 'Prístup zablokovaný: $name';
  }

  @override
  String permBlockedText(String name) {
    return 'Android sa už nespýta. V nastaveniach telefónu otvorte Povolenia → $name a povoľte ho.';
  }

  @override
  String get openSettings => 'Otvoriť nastavenia';
}
