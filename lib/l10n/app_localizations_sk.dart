// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get commonSave => 'Uložiť';

  @override
  String get commonCancel => 'Zrušiť';

  @override
  String get commonDelete => 'Odstrániť';

  @override
  String get commonClose => 'Zavrieť';

  @override
  String get commonSend => 'Odoslať';

  @override
  String get commonRetry => 'Skúsiť znova';

  @override
  String get commonClear => 'Vymazať';

  @override
  String get commonBack => 'Späť';

  @override
  String get commonSettings => 'Nastavenia';

  @override
  String get commonSystem => 'Systém';

  @override
  String get commonNotSet => 'Nenastavené';

  @override
  String get commonEmail => 'E-mail';

  @override
  String get commonToday => 'Dnes';

  @override
  String get commonYesterday => 'Včera';

  @override
  String get errorGeneric => 'Ups, niečo sa pokazilo. Skúste to prosím neskôr.';

  @override
  String get errorNetwork =>
      'Nepodarilo sa spojiť so serverom. Skontrolujte pripojenie.';

  @override
  String get settingsLanguage => 'Jazyk';

  @override
  String get settingsLanguageHelper => 'Systém použije jazyk vášho telefónu.';

  @override
  String get chatVoiceUnavailable =>
      'Hlasový vstup nie je dostupný. Skontrolujte v Nastaveniach povolenia pre mikrofón a rozpoznávanie reči.';

  @override
  String get chatHomeUsedInstead =>
      'Použije sa namiesto toho vaša domáca adresa.';

  @override
  String get chatLocationAskEachTime => 'Poloha: pýtať sa vždy';

  @override
  String get chatLocationCurrent => 'Aktuálna poloha';

  @override
  String get chatLocationNearHome => 'Pri domove';

  @override
  String get chatLocationNone => 'Bez polohy';

  @override
  String get chatLocationSheetTitle => 'Kde hľadať v tomto chate';

  @override
  String get chatLocationMyCurrent => 'Moja aktuálna poloha';

  @override
  String chatLocationHomeOption(String label) {
    return 'Domov · $label';
  }

  @override
  String get chatLocationAskMe => 'Pýtať sa vždy';

  @override
  String get chatLocationSheetNote => 'Pre ďalšie vyhľadávania v tomto chate.';

  @override
  String get chatComposerHint => 'Napíšte svoju zdravotnú otázku...';

  @override
  String get chatComposerListening => 'Počúvam...';

  @override
  String get chatComposerStopRecording => 'Zastaviť nahrávanie';

  @override
  String get chatComposerVoiceInput => 'Hlasový vstup';

  @override
  String get chatHeaderHistory => 'História chatov';

  @override
  String get chatNewChat => 'Nový chat';

  @override
  String chatHeaderLocationSemantics(String location) {
    return 'Kde hľadať: $location. Zmeniť';
  }

  @override
  String get chatHistoryCloseBarrier => 'Zavrieť chaty';

  @override
  String get chatHistoryTitle => 'Chaty';

  @override
  String get chatHistorySearchHint => 'Hľadať v chatoch';

  @override
  String get chatHistoryEmpty => 'Zatiaľ žiadne chaty';

  @override
  String chatHistoryNoMatch(String query) {
    return 'Žiadny chat nezodpovedá „$query“';
  }

  @override
  String chatTodayAt(String time) {
    return 'Dnes o $time';
  }

  @override
  String chatYesterdayAt(String time) {
    return 'Včera o $time';
  }

  @override
  String get chatNotMedicalAdvice =>
      'Nie je to lekárska rada. Obráťte sa na odborníka.';

  @override
  String get chatErrorUrgentPrefix => 'Ak je to naliehavé, zavolajte na ';

  @override
  String get chatErrorEmergencyMiddle => ' (tiesňová linka) alebo ';

  @override
  String get chatErrorAmbulanceSuffix => ' (záchranná služba).';

  @override
  String chatCallNumber(String number) {
    return 'Zavolať $number';
  }

  @override
  String get chatGrannyErrorUrgent => 'Ak je to naliehavé, zavolajte:';

  @override
  String get chatEmergencyName => 'tiesňová linka';

  @override
  String get chatAmbulanceName => 'záchranná služba';

  @override
  String chatCallNumberNamed(String number, String name) {
    return 'Zavolať $number, $name';
  }

  @override
  String get chatGrannyYouSaid => 'Vy ste povedali';

  @override
  String get chatGrannyWriting => 'Píšem…';

  @override
  String get chatTryAsking => 'Skúste sa opýtať';

  @override
  String get chatSuggestionHeadaches => 'Kto lieči časté bolesti hlavy?';

  @override
  String get chatSuggestionPediatrician => 'Pediater v mojom okolí';

  @override
  String get chatWelcomeHi => 'Dobrý deň! ';

  @override
  String get chatWelcomeIntro => 'Som váš\nzdravotný asistent';

  @override
  String get chatGrannyWelcomeIntro => 'Som váš zdravotný asistent';

  @override
  String get chatWelcomeBody =>
      'Opýtajte sa na príznaky, nájdite lekára vo svojom okolí alebo zistite, čo robiť ďalej. Odpovede budú krátke a jasné.';

  @override
  String get chatWelcomeDisclaimer =>
      'Nie je to diagnóza · Tiesňové volanie: 112';

  @override
  String get chatDoctorOpensDetails => 'Otvorí podrobnosti o ambulancii';

  @override
  String get chatDoctorViewDetails => 'Zobraziť podrobnosti';

  @override
  String get chatLocationCardTitle => 'Kde mám hľadať?';

  @override
  String get chatLocationCardReason =>
      'Zdieľajte polohu, aby som mohol najprv ukázať najbližších lekárov.';

  @override
  String get chatLocationUseCurrent => 'Použiť moju aktuálnu polohu';

  @override
  String get chatLocationSetHome => 'Nastaviť domácu adresu';

  @override
  String get chatLocationRemember => 'Zapamätať pre tento chat';

  @override
  String get chatLocationNotNow => 'Teraz nie';

  @override
  String get chatLocationPrivacyNote =>
      'Použije sa len v tomto chate na zoradenie výsledkov podľa vzdialenosti. Asistent vidí mesto, nie presné miesto.';

  @override
  String get chatLocationFinding => 'Zisťujem, kde hľadať…';

  @override
  String get chatLocationSending => 'Odosielam…';

  @override
  String get chatLocationSearchingHome => 'Hľadám pri vašom domove';

  @override
  String get chatLocationSearchingCurrent =>
      'Hľadám pri vašej aktuálnej polohe';

  @override
  String get chatLocationNotShared => 'Poloha nebola zdieľaná';

  @override
  String get chatLocationNoneShared => 'Nebola zdieľaná žiadna poloha';

  @override
  String get authGoogleFailed =>
      'Prihlásenie cez Google zlyhalo. Skúste to znova.';

  @override
  String get authNoIdToken => 'Google nevrátil ID token.';

  @override
  String get authNotSignedIn => 'Nie ste prihlásený.';

  @override
  String get authRejected => 'Server odmietol prihlásenie cez Google.';

  @override
  String get authDisabled => 'Tento spôsob prihlásenia je na serveri vypnutý.';

  @override
  String authFailed(int code) {
    return 'Prihlásenie zlyhalo ($code).';
  }

  @override
  String get authLoginUnknownError => 'Niečo sa pokazilo. Skúste to znova.';

  @override
  String get authLoginContinueGoogle => 'Pokračovať cez Google';

  @override
  String get authDeleteAccountTitle => 'Odstrániť účet?';

  @override
  String get authDeleteAccountMessage =>
      'Váš účet, chaty a všetko, čo si o vás asistent pamätá, sa odstránia zo servera. Vaše osobné údaje, zdravotná karta a nastavenia sa odstránia z tohto zariadenia. Túto akciu nie je možné vrátiť späť.';

  @override
  String get authDeleteLocalDataTitle =>
      'Odstrániť vaše údaje v tomto zariadení?';

  @override
  String get authDeleteLocalDataMessage =>
      'Vaše osobné údaje, zdravotná karta, nastavenia a súhlasy sa z tohto zariadenia natrvalo odstránia a budete odhlásený. Váš účet a chaty na serveri ostanú nedotknuté.';

  @override
  String get coreLinkOpenFailed => 'Odkaz sa nepodarilo otvoriť';

  @override
  String get locationServiceOff => 'Poloha je na tomto zariadení vypnutá.';

  @override
  String get locationTurnOn => 'Zapnúť';

  @override
  String get locationPermissionDenied => 'Povolenie na polohu nebolo udelené.';

  @override
  String get locationBlocked =>
      'Prístup k polohe je pre HealthFinder zablokovaný.';

  @override
  String get locationUnavailable =>
      'Nepodarilo sa zistiť vašu polohu. Skúste to znova.';

  @override
  String get coreQuestionLabel => 'Vaša otázka';

  @override
  String get coreQuestionListening => 'Počúvam…';

  @override
  String get coreQuestionHint => 'Napíšte otázku…';

  @override
  String get coreQuestionStopRecording => 'Zastaviť nahrávanie';

  @override
  String get coreQuestionAskByVoice => 'Opýtať sa hlasom';

  @override
  String get coreQuestionSend => 'Odoslať otázku';

  @override
  String get navHome => 'Domov';

  @override
  String get navChat => 'Chat';

  @override
  String get navProfile => 'Profil';

  @override
  String get registrationLanguageHeading => 'Preferovaný jazyk';

  @override
  String get homeMoodVeryBad => 'Veľmi zle';

  @override
  String get homeMoodBad => 'Zle';

  @override
  String get homeMoodOkay => 'Ujde to';

  @override
  String get homeMoodGood => 'Dobre';

  @override
  String get homeMoodGreat => 'Skvele';

  @override
  String get homeWeatherUvIndex => 'UV index';

  @override
  String get homeWeatherAirPressure => 'Tlak vzduchu';

  @override
  String get homeWeatherAirQuality => 'Kvalita ovzdušia';

  @override
  String get homeWeatherPollen => 'Peľ';

  @override
  String get homeWeatherHeatwaveRisk => 'Riziko horúčav';

  @override
  String get homeWeatherHumidity => 'Vlhkosť';

  @override
  String get homeAiTitle => 'AI zdravotný asistent';

  @override
  String get homeAiIntro =>
      'Pýtajte sa na príznaky, hľadajte ambulancie\nalebo získajte zdravotné informácie.';

  @override
  String get homeAiOpenChat => 'Otvoriť chat';

  @override
  String get homeAiQuestionHint => 'Napíšte svoju zdravotnú otázku...';

  @override
  String get homeMedsTitle => 'Dnešné lieky';

  @override
  String get homeMedsTitleGranny => 'Dnešné lieky';

  @override
  String get homeMedsOpen => 'Otvoriť lieky';

  @override
  String homeMedsTaken(int taken, int total) {
    return '$taken z $total užitých';
  }

  @override
  String homeMedsMoreCount(int count) {
    return 'ďalšie: $count';
  }

  @override
  String get homeMedsProgress => 'Dnešný postup';

  @override
  String get homeMedsMarkTaken => 'Označiť ako užité';

  @override
  String get homeMedsDoseTaken => 'Dávka označená ako užitá';

  @override
  String get homeMoodTitle => 'Dnešná nálada';

  @override
  String get homeMoodGrannyTitle => 'Ako sa cítite?';

  @override
  String get homeMoodOpenHistory => 'Otvoriť históriu nálad';

  @override
  String get homeMoodNoteOptional => 'Poznámka (nepovinné)';

  @override
  String get homeMoodSelected => 'Vybrané';

  @override
  String get homeMoodNoteHint => 'Pridajte poznámku...';

  @override
  String get homeMoodSaving => 'Ukladá sa...';

  @override
  String get homeMoodSaved => 'Uložené';

  @override
  String get homeMoodVoiceNote => 'Pridať poznámku hlasom';

  @override
  String get homeWeatherTitle => 'Počasie a zdravie';

  @override
  String homeWeatherGrannyTitle(String city) {
    return 'Počasie v meste $city';
  }

  @override
  String get homeWeatherOpen => 'Otvoriť počasie';

  @override
  String get medicalTitle => 'Zdravotná karta';

  @override
  String get medicalSignInPrompt =>
      'Prihláste sa, aby ste videli svoju zdravotnú kartu.';

  @override
  String get medicalStorageNote =>
      'Údaje sa ukladajú lokálne v tomto zariadení a nezdieľajú sa automaticky s lekármi ani záchrannými službami.';

  @override
  String get medicalSectionInfo => 'Zdravotné údaje';

  @override
  String get medicalBloodType => 'Krvná skupina';

  @override
  String get medicalPregnancyDueDate => 'Predpokladaný termín pôrodu';

  @override
  String get medicalDatePlaceholder => 'DD. / MM. / RRRR';

  @override
  String get medicalStepFreeAccess => 'Bezbariérový prístup';

  @override
  String get medicalSectionInsurance => 'Poistenie a lekár';

  @override
  String get medicalHealthInsurance => 'Zdravotná poisťovňa';

  @override
  String get medicalInsuranceOther => 'Iná';

  @override
  String get medicalInsurerName => 'Názov poisťovne';

  @override
  String get medicalPersonalDoctor => 'Obvodný lekár';

  @override
  String get medicalDoctorPhone => 'Telefón lekára';

  @override
  String get medicalAllergiesTitle => 'Alergie a intolerancie';

  @override
  String get medicalAddAllergy => 'Pridať alergiu alebo intoleranciu';

  @override
  String get medicalConditionsTitle => 'Chronické ochorenia';

  @override
  String get medicalAddCondition => 'Pridať ochorenie';

  @override
  String get medicalImplantsTitle => 'Implantáty a pomôcky';

  @override
  String get medicalAddImplant => 'Pridať implantát alebo pomôcku';

  @override
  String get medicalSurgeriesTitle => 'Prekonané operácie';

  @override
  String get medicalAddSurgery => 'Pridať operáciu';

  @override
  String get medicalContactsTitle => 'Kontakty pre prípad núdze';

  @override
  String get medicalAddContact => 'Pridať kontakt';

  @override
  String medicalSince(int year) {
    return 'Od $year';
  }

  @override
  String get medicalPrimary => 'Hlavný';

  @override
  String get medicalKindAllergy => 'Alergia';

  @override
  String get medicalKindIntolerance => 'Intolerancia';

  @override
  String get medicalCategoryMedication => 'Liek';

  @override
  String get medicalCategoryFood => 'Jedlo';

  @override
  String get medicalCategoryOther => 'Iné';

  @override
  String get medicalNothingAdded => 'Nič nepridané';

  @override
  String get medicalSheetAddCondition => 'Pridať ochorenie';

  @override
  String get medicalSheetEditCondition => 'Upraviť ochorenie';

  @override
  String get medicalSheetAddAllergy => 'Pridať alergiu';

  @override
  String get medicalSheetEditAllergy => 'Upraviť alergiu';

  @override
  String get medicalSheetAddImplant => 'Pridať implantát alebo pomôcku';

  @override
  String get medicalSheetEditImplant => 'Upraviť implantát alebo pomôcku';

  @override
  String get medicalSheetAddSurgery => 'Pridať operáciu';

  @override
  String get medicalSheetEditSurgery => 'Upraviť operáciu';

  @override
  String get medicalSheetAddContact => 'Pridať kontakt pre prípad núdze';

  @override
  String get medicalSheetEditContact => 'Upraviť kontakt pre prípad núdze';

  @override
  String get medicalFieldName => 'Názov';

  @override
  String get medicalFieldSinceYear => 'Od (rok)';

  @override
  String get medicalFieldNote => 'Poznámka';

  @override
  String get medicalFieldType => 'Typ';

  @override
  String get medicalFieldCategory => 'Kategória';

  @override
  String get medicalFieldReaction => 'Reakcia';

  @override
  String get medicalFieldYear => 'Rok';

  @override
  String get medicalFieldRelation => 'Vzťah';

  @override
  String get medicalFieldPhone => 'Telefón';

  @override
  String get medicalHintCondition => 'napr. Astma';

  @override
  String get medicalHintSinceYear => 'napr. 2015';

  @override
  String get medicalHintAllergy => 'napr. Penicilín';

  @override
  String get medicalHintReaction => 'napr. Vyrážka';

  @override
  String get medicalHintImplant => 'napr. Kardiostimulátor';

  @override
  String get medicalHintSurgery => 'napr. Apendektómia';

  @override
  String get medicalHintSurgeryYear => 'napr. 2019';

  @override
  String get medicalHintRelation => 'napr. Matka';

  @override
  String get medicalAllergyTypeHelper =>
      'Alergia môže vyvolať závažnú reakciu, intolerancia nie.';

  @override
  String get medicalPrimaryContact => 'Hlavný kontakt';

  @override
  String get medicalPrimaryContactSubtitle => 'V núdzi sa volá ako prvý';

  @override
  String medicalRequiredLabel(String label) {
    return '$label (povinné)';
  }

  @override
  String get medicalSaveError => 'Ups, niečo sa pokazilo. Skúste to znova.';

  @override
  String get medicalDeleteTitle => 'Odstrániť tento záznam?';

  @override
  String get medicalDeleteMessage => 'Nedá sa obnoviť.';

  @override
  String get medicalHeroKickerGranny => 'Núdzová karta';

  @override
  String get medicalHeroKicker => 'HEALTHFINDER · NÚDZOVÁ KARTA';

  @override
  String get medicalHeroTitle => 'Núdzové zdravotné údaje';

  @override
  String get medicalHeroBody =>
      'Dôležité informácie, ktoré môžete mať na jednom mieste.';

  @override
  String get clinicDetailsTitle => 'Detail ambulancie';

  @override
  String get clinicNotFound =>
      'Táto ambulancia nie je uložená v tomto telefóne. Požiadajte asistenta, aby ju vyhľadal znova.';

  @override
  String get clinicLoading => 'Načítava sa…';

  @override
  String get clinicSectionContact => 'Kontaktné údaje';

  @override
  String get clinicSectionDetails => 'Podrobnosti';

  @override
  String get clinicSectionSource => 'Zdroj informácií';

  @override
  String get clinicCall => 'Zavolať do ambulancie';

  @override
  String get clinicDirections => 'Navigovať';

  @override
  String get clinicAddress => 'Adresa';

  @override
  String get clinicPhone => 'Telefón';

  @override
  String clinicDirectionsTo(String address) {
    return 'Navigácia na adresu $address';
  }

  @override
  String clinicCallNumber(String phone) {
    return 'Zavolať na $phone';
  }

  @override
  String clinicCallClinic(String phone) {
    return 'Zavolať do ambulancie, $phone';
  }

  @override
  String clinicWriteEmail(String email) {
    return 'Napísať e-mail na $email';
  }

  @override
  String clinicDistanceAway(String distance) {
    return '$distance odtiaľto';
  }

  @override
  String clinicSourceLine(String source) {
    return 'Zdroj: $source ↗';
  }

  @override
  String clinicOpenSource(String source) {
    return 'Otvoriť zdroj: $source';
  }

  @override
  String get clinicSourceDisclaimer =>
      'Ordinačné hodiny a kontakty sa môžu zmeniť. Overte si ich priamo v ambulancii.';

  @override
  String clinicRowToday(String day) {
    return '$day (dnes)';
  }

  @override
  String get clinicTodayClosed => 'Dnes zatvorené';

  @override
  String clinicTodayOpenNow(String hours) {
    return 'Dnes $hours · Teraz otvorené';
  }

  @override
  String clinicTodayClosedNow(String hours) {
    return 'Dnes $hours · Teraz zatvorené';
  }

  @override
  String clinicTodayHours(String hours) {
    return 'Dnes $hours';
  }

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileNotSignedIn => 'Nie ste prihlásený';

  @override
  String get profileSignOut => 'Odhlásiť sa';

  @override
  String get profileGroupMyHealth => 'Moje zdravie';

  @override
  String get profileGroupGeneral => 'Všeobecné';

  @override
  String get profileMenuMedicalCardTitle => 'Zdravotná karta';

  @override
  String get profileMenuMedicalCardSubtitle =>
      'Krvná skupina, alergie, ochorenia, lieky';

  @override
  String get profileMenuMedicationsTitle => 'Moje lieky';

  @override
  String get profileMenuMedicationsSubtitle => 'Rozvrhy a pripomienky';

  @override
  String get profileMenuMoodTitle => 'Denník nálady';

  @override
  String get profileMenuMoodSubtitle => 'História nálady a poznámky';

  @override
  String get profileMenuPreventionTitle => 'Prevencia a tipy';

  @override
  String get profileMenuPreventionSubtitle =>
      'Články a praktické zdravotné rady';

  @override
  String get profileMenuPersonalTitle => 'Osobné údaje';

  @override
  String get profileMenuPersonalSubtitle =>
      'Meno, dátum narodenia, výška, váha, poloha';

  @override
  String get profileMenuSettingsTitle => 'Nastavenia';

  @override
  String get profileMenuSettingsSubtitle =>
      'Upozornenia, súkromie, jazyk, pomoc, účet';

  @override
  String get settingsThemeLight => 'Svetlý';

  @override
  String get settingsThemeDark => 'Tmavý';

  @override
  String get settingsRepeatOff => 'Vypnuté';

  @override
  String settingsRepeatMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String settingsTermsAccepted(String date) {
    return 'Prijaté $date';
  }

  @override
  String get settingsTermsNotAccepted => 'Neprijaté';

  @override
  String get settingsSectionPreferences => 'Predvoľby aplikácie';

  @override
  String get settingsSectionNotifications => 'Upozornenia';

  @override
  String get settingsSectionPrivacy => 'Súkromie a údaje';

  @override
  String get settingsSectionHelp => 'Pomoc a podpora';

  @override
  String get settingsSectionAccount => 'Účet';

  @override
  String get settingsTheme => 'Motív';

  @override
  String get settingsEasyView => 'Jednoduché zobrazenie';

  @override
  String get settingsEasyViewSubtitle => 'Väčší text a jednoduchšie obrazovky';

  @override
  String get settingsMedReminders => 'Pripomienky liekov';

  @override
  String get settingsMedRemindersSubtitle => 'V čase podľa vášho rozvrhu';

  @override
  String get settingsRepeat => 'Opakovať, ak nie je označené';

  @override
  String get settingsRepeatSubtitle => 'Pripomínať znova, kým dávku neoznačíte';

  @override
  String get settingsMoodCheckIn => 'Denná nálada';

  @override
  String get settingsMoodCheckInSubtitle =>
      'Denná pripomienka na zapísanie nálady';

  @override
  String get settingsCheckInTime => 'Čas pripomienky';

  @override
  String get settingsMoodCheckInTime => 'Čas pripomienky nálady';

  @override
  String get settingsHealthAlerts => 'Zdravotné upozornenia';

  @override
  String get settingsHealthAlertsSubtitle => 'Horúčavy, peľ a kvalita ovzdušia';

  @override
  String get settingsTips => 'Tipy a odporúčania';

  @override
  String get settingsAiChat => 'Spracovanie údajov v AI chate';

  @override
  String get settingsAiChatSubtitle =>
      'Vaše správy sa spracúvajú na našom serveri';

  @override
  String get settingsAiContext => 'Zdieľať zdravotnú kartu s AI';

  @override
  String get settingsAiContextSubtitle =>
      'Odošle sa s vašimi otázkami ako kontext';

  @override
  String get settingsRememberLocation => 'Pamätať si polohu v chate';

  @override
  String get settingsRememberLocationSubtitle =>
      'Miesto hľadania lekárov sa pýta raz za chat. Vypnuté: pred každým hľadaním';

  @override
  String get settingsAppLock => 'Zámok aplikácie';

  @override
  String get settingsAppLockSubtitle =>
      'Face ID alebo odtlačok prsta na otvorenie aplikácie';

  @override
  String get settingsPrivacyPolicy => 'Zásady ochrany osobných údajov';

  @override
  String get settingsTerms => 'Podmienky používania';

  @override
  String get settingsDeleteLocalData => 'Odstrániť lokálne údaje';

  @override
  String get settingsDeleteLocalDataSubtitle =>
      'Osobné údaje, zdravotná karta a nastavenia v tomto zariadení';

  @override
  String get settingsFaq => 'Časté otázky';

  @override
  String get settingsContactSupport => 'Kontaktovať podporu';

  @override
  String get settingsAppVersion => 'Verzia aplikácie';

  @override
  String get settingsSignOut => 'Odhlásiť sa';

  @override
  String get settingsDeleteAccount => 'Odstrániť účet';

  @override
  String get personalTitle => 'Osobné údaje';

  @override
  String get personalName => 'Meno';

  @override
  String get personalNameHelper => 'Z vášho účtu Google. Môžete ho zmeniť.';

  @override
  String get personalDateOfBirth => 'Dátum narodenia';

  @override
  String get personalDatePlaceholder => 'DD / MM / RRRR';

  @override
  String get personalSex => 'Pohlavie';

  @override
  String get personalSexFemale => 'Žena';

  @override
  String get personalSexMale => 'Muž';

  @override
  String get personalSexOther => 'Iné';

  @override
  String get personalHeight => 'Výška';

  @override
  String get personalHeightUnit => 'cm';

  @override
  String get personalWeight => 'Váha';

  @override
  String get personalWeightUnit => 'kg';

  @override
  String get personalHomeLocation => 'Domov';

  @override
  String get personalHomeLocationHelper =>
      'Používa sa na hľadanie lekárov v okolí domova.';

  @override
  String get personalSetOnMap => 'Nastaviť na mape';

  @override
  String get homeLocationTitle => 'Adresa domova';

  @override
  String get homeLocationApproximate =>
      'Telefón zdieľa len približnú polohu. Posuňte mapu tak, aby bol špendlík na vašom domove.';

  @override
  String get homeLocationFinding => 'Hľadá sa adresa…';

  @override
  String get homeLocationHint =>
      'Posuňte mapu tak, aby bol špendlík na vašom domove, alebo použite aktuálnu polohu.';

  @override
  String get homeLocationUseCurrent => 'Použiť moju aktuálnu polohu';

  @override
  String get homeLocationSave => 'Uložiť adresu domova';

  @override
  String get homeLocationRemove => 'Odstrániť adresu domova';

  @override
  String get homeLocationAccessAllowed => 'Prístup k polohe: povolený';

  @override
  String get homeLocationAccessNotAsked =>
      'Prístup k polohe: zatiaľ nepovolený. Aplikácia sa opýta pri použití.';

  @override
  String get homeLocationAccessBlocked => 'Prístup k polohe: zablokovaný';

  @override
  String get homeLocationServiceOff => 'Poloha je v tomto zariadení vypnutá';

  @override
  String get homeLocationOpenSettings => 'Otvoriť nastavenia';

  @override
  String get onboardingSkipForNow => 'Zatiaľ preskočiť';

  @override
  String get onboardingContinueLabel => 'Pokračovať';

  @override
  String get onboardingFinishSetupLater => 'Dokončiť nastavenie neskôr';

  @override
  String onboardingStepOfTotal(int number, int total) {
    return 'KROK $number Z $total';
  }

  @override
  String onboardingStepOfTotalA11y(int number, int total) {
    return 'Krok $number z $total';
  }

  @override
  String onboardingStepKicker(int number, String name) {
    return 'KROK $number  •  $name';
  }

  @override
  String get onboardingUpdateLater => 'Tieto údaje môžete neskôr zmeniť.';

  @override
  String get onboardingAddNameToContinue =>
      'Ak chcete pokračovať, zadajte svoje meno.';

  @override
  String get onboardingUseAnotherAccountTitle => 'Použiť iný účet?';

  @override
  String get onboardingUseAnotherAccountText =>
      'Budete odhlásení. Doteraz zadané údaje zostanú pri tomto účte.';

  @override
  String get onboardingStay => 'Zostať';

  @override
  String get onboardingCouldNotSave => 'Nepodarilo sa uložiť. Skúste to znova.';

  @override
  String get registrationWelcomeKicker => 'VITAJTE';

  @override
  String get registrationIntroTitle => 'Zdravie jednoduchšie.';

  @override
  String get registrationIntroSubtitle =>
      'Nájdite starostlivosť, spravujte lieky\na majte zdravotné poznámky na jednom mieste.';

  @override
  String get registrationIntroCareTitle => 'Nájdite správnu starostlivosť';

  @override
  String get registrationIntroCareText =>
      'Prezrite si ambulancie a získajte radu v okolí.';

  @override
  String get registrationIntroMedsTitle => 'Nezabudnite na lieky';

  @override
  String get registrationIntroMedsText =>
      'Denné rozpisy a voliteľné pripomienky.';

  @override
  String get registrationIntroSetupHint =>
      'Nastavte si profil v niekoľkých jednoduchých krokoch.';

  @override
  String get registrationGetStarted => 'Začať';

  @override
  String get registrationHaveAccountLogIn => 'Už máte účet? Prihláste sa';

  @override
  String get authLoginAccountSection => 'ÚČET';

  @override
  String get authLoginTitle => 'Prihláste sa do HealthFinder';

  @override
  String get authLoginDescription =>
      'Použite svoj účet Google. Žiadne nové heslo na zapamätanie.';

  @override
  String get authLoginSignOutAnyTime =>
      'Odhlásiť sa môžete kedykoľvek v Nastaveniach.';

  @override
  String get authLoginWhatAppGetsTitle => 'Čo HealthFinder získa';

  @override
  String get authLoginWhatAppGetsText =>
      'Vaše meno a e-mail na vytvorenie profilu. Nič iné z vášho účtu Google.';

  @override
  String get authLoginConsentStart => 'Súhlasím s ';

  @override
  String get authLoginTermsOfService => 'Podmienkami používania';

  @override
  String get authLoginConsentMiddle => ' a prečítal(a) som si ';

  @override
  String get authLoginPrivacyPolicy => 'Zásady ochrany osobných údajov';

  @override
  String get authLoginConsentEnd => '.';

  @override
  String get authLoginHealthStaysOnPhone =>
      'Vaše zdravotné údaje zostávajú v tomto telefóne.';

  @override
  String get authLoginTickToContinue =>
      'Ak chcete pokračovať, začiarknite políčko vyššie.';

  @override
  String get onboardingSigningIn => 'Prihlasovanie…';

  @override
  String onboardingFinishSetupChip(int count) {
    return 'Dokončiť nastavenie · $count';
  }

  @override
  String onboardingFinishSetupA11y(int count) {
    return 'Dokončite nastavenie profilu, zostávajúce kroky: $count';
  }

  @override
  String get onboardingPermLocation => 'Poloha';

  @override
  String get onboardingPermMicrophone => 'Mikrofón';

  @override
  String get onboardingPermissionsSection => 'POVOLENIA';

  @override
  String get onboardingPermTitle => 'Povoľte, čo vám pomôže';

  @override
  String get onboardingPermDescription =>
      'Každé je voliteľné. Telefón vás požiada o potvrdenie.';

  @override
  String get onboardingPermAllowed =>
      'Povolené. Ťuknutím to zmeníte v nastaveniach telefónu.';

  @override
  String get onboardingPermLocationBlocked =>
      'Zablokované v nastaveniach telefónu. Ťuknutím ich otvoríte.';

  @override
  String get onboardingPermLocationText =>
      'Nájdite lekárov vo svojom okolí. Len keď aplikáciu používate.';

  @override
  String get onboardingPermMicrophoneText => 'Pýtajte sa hlasom.';

  @override
  String get onboardingPermChangeLaterTitle => 'Neskôr to môžete zmeniť';

  @override
  String get onboardingPermChangeLaterText =>
      'V nastaveniach telefónu. O upozornenia vás požiadame, keď zapnete pripomienku.';

  @override
  String get onboardingAboutYouSection => 'O VÁS';

  @override
  String get onboardingAboutYouTitle => 'Niečo o vás';

  @override
  String get onboardingAboutYouDescription =>
      'Meno pochádza z účtu Google. Všetko ostatné je voliteľné.';

  @override
  String get onboardingNameRequired => 'Meno *';

  @override
  String get onboardingNameHint => 'Ako vás máme oslovovať';

  @override
  String get onboardingDateOfBirthOptional => 'Dátum narodenia (voliteľné)';

  @override
  String get onboardingSexOptional => 'Pohlavie (voliteľné)';

  @override
  String get onboardingHeightOptional => 'Výška (voliteľné)';

  @override
  String get onboardingWeightOptional => 'Hmotnosť (voliteľné)';

  @override
  String get onboardingShareComfortableTitle =>
      'Uveďte len to, s čím sa cítite pohodlne';

  @override
  String get onboardingShareComfortableText =>
      'Zdravotné údaje môžete doplniť neskôr.';

  @override
  String get onboardingHomeSection => 'DOMOV';

  @override
  String get onboardingHomeTitle => 'Kde je váš domov?';

  @override
  String get onboardingHomeDescription =>
      'Pomôže nájsť lekárov blízko domova, keď máte polohu vypnutú.';

  @override
  String get onboardingDontKnow => 'Neviem';

  @override
  String get onboardingMedicalSection => 'ZDRAVOTNÁ KARTA';

  @override
  String get onboardingMedBasicsTitle => 'Vaša zdravotná karta';

  @override
  String get onboardingMedBasicsDescription =>
      'Užitočná v núdzi aj pri hľadaní správneho lekára. Všetko je voliteľné.';

  @override
  String get onboardingSelectBloodType => 'Vyberte krvnú skupinu';

  @override
  String get onboardingOtherInsurer => 'Iná poisťovňa';

  @override
  String get onboardingOtherInsurerHint => 'napr. zahraničná poisťovňa';

  @override
  String get onboardingGpName => 'Všeobecný lekár';

  @override
  String get onboardingGpNameHint => 'Meno vášho všeobecného lekára';

  @override
  String get onboardingGpPhone => 'Telefón lekára';

  @override
  String get onboardingPrivateMedicalTitle => 'Súkromné zdravotné údaje';

  @override
  String get onboardingPrivateMedicalText =>
      'Uložené v tomto telefóne. Kedykoľvek ich môžete upraviť alebo odstrániť.';

  @override
  String get onboardingExpectedDueDate => 'Predpokladaný termín pôrodu';

  @override
  String get onboardingMedDetailsTitle => 'Ešte pár údajov';

  @override
  String get onboardingMedDetailsDescription =>
      'Odpovedzte len na to, čo sa vás týka.';

  @override
  String get onboardingArePregnant => 'Ste tehotná?';

  @override
  String get onboardingYes => 'Áno';

  @override
  String get onboardingNo => 'Nie';

  @override
  String get onboardingExpectedDueDateRequired =>
      'Predpokladaný termín pôrodu *';

  @override
  String get onboardingChooseDate => 'Vyberte dátum';

  @override
  String get onboardingDueDateHelper =>
      'Povinné pri odpovedi Áno. Po tomto dátume sa skryje.';

  @override
  String get onboardingStepFreeText =>
      'Vozík alebo kočík. Použije sa pri filtrovaní miest.';

  @override
  String get onboardingNotesOptional => 'Poznámky (voliteľné)';

  @override
  String get onboardingNotesHint => 'Čokoľvek ďalšie, čo by mal lekár vedieť';

  @override
  String get onboardingHistoryTitle => 'Zdravotná história';

  @override
  String get onboardingHistoryDescription =>
      'Pridajte, čo viete. Každý záznam otvorí krátky formulár.';

  @override
  String get onboardingAllergiesIntolerances => 'Alergie a intolerancie';

  @override
  String get onboardingImplantsTitle => 'Implantáty a operácie';

  @override
  String get onboardingImplantsDescription =>
      'Pomôcky a prekonané operácie, o ktorých by mal lekár vedieť.';

  @override
  String get onboardingImplantsDevices => 'Implantáty a pomôcky';

  @override
  String get onboardingAddImplant => 'Pridať implantát';

  @override
  String get onboardingEmergencyDescription =>
      'Ľudia, ktorým treba zavolať, ak sa vám niečo stane.';

  @override
  String get onboardingContacts => 'Kontakty';

  @override
  String get onboardingShownOnCardTitle => 'Zobrazené na zdravotnej karte';

  @override
  String get onboardingShownOnCardText =>
      'Aby ich iní mohli v núdzi kontaktovať. Jeden kontakt môže byť hlavný.';

  @override
  String get onboardingPreferencesSection => 'PREDVOĽBY';

  @override
  String get onboardingPrefTitle => 'Prispôsobte si to';

  @override
  String get onboardingPrefDescription =>
      'Pripomienky a súkromie. V Nastaveniach ich môžete kedykoľvek zmeniť.';

  @override
  String get onboardingMedicationRemindersText =>
      'V časoch podľa vášho rozpisu.';

  @override
  String get onboardingMoodCheckInText =>
      'Denná pripomienka na zaznamenanie nálady.';

  @override
  String get onboardingPrivacyChoices => 'Voľby súkromia';

  @override
  String get onboardingPersonalizeAi => 'Prispôsobiť návrhy AI';

  @override
  String get onboardingPersonalizeAiText =>
      'Zdieľa vašu zdravotnú kartu s asistentom. Len ak to zvolíte. Predvolene vypnuté.';

  @override
  String get onboardingChoicesYoursTitle => 'Rozhodnutie je vždy na vás';

  @override
  String get onboardingChoicesYoursText =>
      'Tieto nastavenia môžete kedykoľvek zmeniť.';

  @override
  String get onboardingReviewMySetup => 'Skontrolovať nastavenie';

  @override
  String get onboardingReadyKicker => 'HOTOVO';

  @override
  String get onboardingYourSetup => 'Vaše nastavenie';

  @override
  String get onboardingAboutYou => 'O vás';

  @override
  String get onboardingMedications => 'Lieky';

  @override
  String get onboardingPermissions => 'Povolenia';

  @override
  String get onboardingDone => 'Hotovo';

  @override
  String get onboardingOpenApp => 'Otvoriť HealthFinder';

  @override
  String get onboardingRevisitSettings =>
      'Do Nastavení sa môžete kedykoľvek vrátiť.';

  @override
  String get onboardingSetupComplete => 'NASTAVENIE DOKONČENÉ';

  @override
  String get onboardingAllSet => 'Všetko je pripravené!';

  @override
  String get onboardingProfileReady =>
      'Váš profil je pripravený.\nKaždý údaj môžete kedykoľvek upraviť.';

  @override
  String get onboardingMedicalCardTitle => 'Zdravotná karta';

  @override
  String get onboardingRemindersPrivacy => 'Pripomienky a súkromie';

  @override
  String get onboardingSignedIn => 'Prihlásený';

  @override
  String onboardingPartsShort(int done, int total) {
    return '$done z $total';
  }

  @override
  String get onboardingSkipped => 'Preskočené';

  @override
  String get onboardingComesLater => 'Príde neskôr';

  @override
  String onboardingSkippedList(String names) {
    return 'Preskočené: $names';
  }

  @override
  String get onboardingTapToSetUp => 'Ťuknutím to nastavíte teraz';

  @override
  String get onboardingLegendSkipped =>
      'Preskočené · ťuknutím na časť ju dokončíte';

  @override
  String get onboardingPartPermissions => 'Povolenia';

  @override
  String get onboardingPartPersonal => 'Osobné údaje';

  @override
  String get onboardingPartMedicalBasics => 'Základné údaje';

  @override
  String get onboardingPartMedicalDetails => 'Tehotenstvo a prístup';

  @override
  String get onboardingPartHealthHistory => 'Zdravotná história';

  @override
  String get onboardingPartImplants => 'Implantáty a operácie';

  @override
  String get onboardingPartPreferences => 'Pripomienky a súkromie';

  @override
  String get onboardingPermTurnOffTitle => 'Vypnite to v nastaveniach telefónu';

  @override
  String onboardingPermTurnOffText(String name) {
    return 'HealthFinder nemôže povolenie odobrať sám. V nastaveniach telefónu otvorte Povolenia → $name a zvoľte Nepovoliť.';
  }

  @override
  String onboardingPermBlockedTitle(String name) {
    return 'Prístup zablokovaný: $name';
  }

  @override
  String onboardingPermBlockedText(String name) {
    return 'Android sa už nespýta. V nastaveniach telefónu otvorte Povolenia → $name a povoľte ho.';
  }
}
