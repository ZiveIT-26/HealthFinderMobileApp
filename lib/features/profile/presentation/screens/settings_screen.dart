import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/auth/auth_controller.dart';
import '../../../../core/config/app_links.dart';
import '../../../../core/data/repositories.dart';
import '../../../../core/formatting/dates.dart';
import '../../../../core/links/open_link.dart';
import '../../../../core/mode/mode_variant.dart';
import '../../../../core/storage/app_preferences.dart';
import '../../../../core/storage/consent.dart';
import '../../../../core/storage/settings_scope.dart';
import '../../../../core/theme/granny_theme.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/card_tile.dart';
import '../../../../core/widgets/detail_page.dart';
import '../../../../core/widgets/form_fields.dart';
import '../../../../core/widgets/granny/granny_button.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../core/widgets/section_list.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/user_settings.dart';
import '../widgets/account_actions.dart';
import '../widgets/settings_controls.dart';

List<(String?, String)> _languages(AppLocalizations l10n) => [
      (null, l10n.commonSystem),
      ('en', 'English'),
      ('sk', 'Slovenčina'),
    ];

List<(ThemeMode, String)> _themes(AppLocalizations l10n) => [
      (ThemeMode.system, l10n.commonSystem),
      (ThemeMode.light, l10n.settingsThemeLight),
      (ThemeMode.dark, l10n.settingsThemeDark),
    ];

List<SheetOption<int?>> _repeatIntervals(AppLocalizations l10n) => [
      SheetOption<int?>(null, l10n.settingsRepeatOff),
      SheetOption<int?>(10, l10n.settingsRepeatMinutes(10)),
      SheetOption<int?>(15, l10n.settingsRepeatMinutes(15)),
      SheetOption<int?>(30, l10n.settingsRepeatMinutes(30)),
    ];

/// Subtitle of the Terms of use row, from the `terms` consent.
String _termsStatus(AppLocalizations l10n, Consent? terms) =>
    terms != null && terms.isValid
        ? l10n.settingsTermsAccepted(formatDate(terms.grantedAt, l10n.localeName))
        : l10n.settingsTermsNotAccepted;

String _label<T>(List<SheetOption<T>> options, T value) =>
    options.firstWhere((o) => o.value == value, orElse: () => options.first).label;

/// Settings: app preferences, notifications, privacy and help, one scroll.
///
/// Device settings (language, theme, app lock) are in [AppPreferences],
/// per-account ones in `user_settings` and `consents`. Everything is saved
/// as soon as it changes.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Repositories? _repositories;
  Stream<UserSettings>? _settings;
  Stream<bool>? _aiChat;
  Stream<bool>? _aiContext;
  Stream<Consent?>? _terms;
  final Future<PackageInfo> _packageInfo = PackageInfo.fromPlatform();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_repositories != null) return;
    final repositories = _repositories = RepositoriesScope.of(context);
    if (repositories.currentUser.isSignedIn) {
      _settings = repositories.userSettings.watch();
      _aiChat = repositories.consents.watchValid(ConsentType.aiChat);
      _aiContext = repositories.consents.watchValid(ConsentType.aiContext);
      _terms = repositories.consents.watchLatest(ConsentType.terms);
    }
  }

  @override
  Widget build(BuildContext context) {
    final preferences = SettingsScope.of(context);
    final l10n = AppLocalizations.of(context);
    return DetailPage(
      title: l10n.commonSettings,
      realTextSize: true,
      body: StreamBuilder<UserSettings>(
        stream: _settings,
        builder: (context, settings) => StreamBuilder<bool>(
          stream: _aiChat,
          builder: (context, aiChat) => StreamBuilder<bool>(
            stream: _aiContext,
            builder: (context, aiContext) => _content(
              preferences,
              settings.data,
              aiChat: aiChat.data ?? false,
              aiContext: aiContext.data ?? false,
            ),
          ),
        ),
      ),
    );
  }

  /// [settings] is null until loaded or when signed out: the per-account
  /// rows are then disabled.
  Widget _content(
    AppPreferences preferences,
    UserSettings? settings, {
    required bool aiChat,
    required bool aiContext,
  }) {
    final hasAccount = settings != null;
    final s = settings ?? UserSettings.defaults;
    final l10n = AppLocalizations.of(context);

    return SectionList(
      children: [
        SectionTitle(l10n.settingsSectionPreferences),
        // Labeled choices, as on Personal Information.
        LabeledField(
          label: l10n.settingsLanguage,
          helper: l10n.settingsLanguageHelper,
          child: ChoiceGroup<String?>(
            options: _languages(l10n),
            value: preferences.locale?.languageCode,
            allowNone: false,
            onChanged: (code) => preferences.setLocale(code == null ? null : Locale(code)),
          ),
        ),
        LabeledField(
          label: l10n.settingsTheme,
          child: ChoiceGroup<ThemeMode>(
            options: _themes(l10n),
            value: preferences.themeMode,
            allowNone: false,
            onChanged: (mode) {
              if (mode != null) preferences.setThemeMode(mode);
            },
          ),
        ),
        // Device setting; switches screens to their granny variant
        // (ModeVariant, docs/granny-mode.md).
        GroupedCard(children: [
          SettingsSwitchTile(
            // Shown to users as "Easy view"; "Granny mode" is the internal name.
            title: l10n.settingsEasyView,
            subtitle: l10n.settingsEasyViewSubtitle,
            value: preferences.grannyMode,
            onChanged: preferences.setGrannyMode,
          ),
        ]),
        SectionTitle(l10n.settingsSectionNotifications),
        GroupedCard(children: [
          SettingsSwitchTile(
            title: l10n.settingsMedReminders,
            subtitle: l10n.settingsMedRemindersSubtitle,
            value: s.medicationRemindersEnabled,
            enabled: hasAccount,
            onChanged: (v) => _update((current) => current.copyWith(medicationRemindersEnabled: v)),
          ),
          SettingsValueTile(
            title: l10n.settingsRepeat,
            subtitle: l10n.settingsRepeatSubtitle,
            value: _label(_repeatIntervals(l10n), s.repeatReminderMinutes),
            enabled: hasAccount && s.medicationRemindersEnabled,
            onTap: () => _pickRepeat(s),
          ),
          SettingsSwitchTile(
            title: l10n.settingsMoodCheckIn,
            subtitle: l10n.settingsMoodCheckInSubtitle,
            value: s.moodRemindersEnabled,
            enabled: hasAccount,
            onChanged: (v) => _update((current) => current.copyWith(moodRemindersEnabled: v)),
          ),
          SettingsValueTile(
            title: l10n.settingsCheckInTime,
            value: MaterialLocalizations.of(context)
                .formatTimeOfDay(s.moodReminderTime, alwaysUse24HourFormat: true),
            enabled: hasAccount && s.moodRemindersEnabled,
            onTap: () => _pickCheckInTime(s),
          ),
          SettingsSwitchTile(
            title: l10n.settingsHealthAlerts,
            subtitle: l10n.settingsHealthAlertsSubtitle,
            value: s.healthAlertsEnabled,
            enabled: hasAccount,
            onChanged: (v) => _update((current) => current.copyWith(healthAlertsEnabled: v)),
          ),
          SettingsSwitchTile(
            title: l10n.settingsTips,
            value: s.recommendationsEnabled,
            enabled: hasAccount,
            onChanged: (v) => _update((current) => current.copyWith(recommendationsEnabled: v)),
          ),
        ]),
        SectionTitle(l10n.settingsSectionPrivacy),
        GroupedCard(children: [
          SettingsSwitchTile(
            title: l10n.settingsAiChat,
            subtitle: l10n.settingsAiChatSubtitle,
            value: aiChat,
            enabled: hasAccount,
            onChanged: _setAiChat,
          ),
          SettingsSwitchTile(
            title: l10n.settingsAiContext,
            subtitle: l10n.settingsAiContextSubtitle,
            value: aiChat && aiContext,
            enabled: hasAccount && aiChat,
            onChanged: (v) => _setConsent(ConsentType.aiContext, v),
          ),
          SettingsSwitchTile(
            title: l10n.settingsRememberLocation,
            subtitle: l10n.settingsRememberLocationSubtitle,
            value: preferences.chatLocationRemember,
            onChanged: preferences.setChatLocationRemember,
          ),
          SettingsSwitchTile(
            title: l10n.settingsAppLock,
            subtitle: l10n.settingsAppLockSubtitle,
            value: preferences.appLockEnabled,
            onChanged: preferences.setAppLockEnabled,
          ),
          SettingsLinkTile(
            title: l10n.settingsPrivacyPolicy,
            external: true,
            onTap: _linkAction(AppLinks.privacyPolicy),
          ),
          StreamBuilder<Consent?>(
            stream: _terms,
            builder: (context, terms) => SettingsLinkTile(
              title: l10n.settingsTerms,
              subtitle: _termsStatus(l10n, terms.data),
              external: true,
              onTap: _linkAction(AppLinks.termsOfUse),
            ),
          ),
          CardTile(
            title: l10n.settingsDeleteLocalData,
            subtitle: l10n.settingsDeleteLocalDataSubtitle,
            titleColor: AppColors.actionPink,
            enabled: hasAccount,
            onTap: () => confirmDeleteLocalData(context),
            trailing: Icon(
              Icons.delete_outline,
              size: context.isGrannyMode ? 28 : 20,
              color: AppColors.actionPink,
            ),
          ),
        ]),
        SectionTitle(l10n.settingsSectionHelp),
        GroupedCard(children: [
          SettingsLinkTile(
            title: l10n.settingsFaq,
            external: true,
            onTap: _linkAction(AppLinks.faq),
          ),
          SettingsLinkTile(
            title: l10n.settingsContactSupport,
            external: true,
            onTap: _linkAction(
              AppLinks.supportEmail == null
                  ? null
                  : 'mailto:${AppLinks.supportEmail}',
            ),
          ),
          FutureBuilder<PackageInfo>(
            future: _packageInfo,
            builder: (context, info) => CardTile(
              title: l10n.settingsAppVersion,
              trailing: Text(
                info.data == null ? '—' : info.data!.version,
                style: context.isGrannyMode ? GrannyTextStyles.label : AppTextStyles.detailRowValue,
              ),
            ),
          ),
        ]),
        SectionTitle(l10n.settingsSectionAccount),
        if (context.isGrannyMode) ...[
          GrannyButton(
            label: l10n.settingsSignOut,
            icon: const Icon(Icons.logout),
            variant: GrannyButtonVariant.soft,
            onTap: hasAccount ? authController.signOut : null,
          ),
          GrannyButton(
            label: l10n.settingsDeleteAccount,
            icon: const Icon(Icons.delete_outline),
            variant: GrannyButtonVariant.danger,
            onTap: hasAccount ? () => confirmDeleteAccount(context) : null,
          ),
        ] else ...[
          AppButton.text(
            l10n.settingsSignOut,
            variant: AppButtonVariant.soft,
            size: AppButtonSize.large,
            expanded: true,
            onTap: hasAccount ? authController.signOut : null,
          ),
          AppButton.text(
            l10n.settingsDeleteAccount,
            variant: AppButtonVariant.soft,
            size: AppButtonSize.large,
            expanded: true,
            // Destructive: soft pink fill with pink text, like the mood
            // card's voice button.
            backgroundColor: AppColors.pinkSoft,
            foregroundColor: AppColors.actionPink,
            onTap: hasAccount ? () => confirmDeleteAccount(context) : null,
          ),
        ],
      ],
    );
  }

  /// Applies [change] to the stored settings, not to the last value the
  /// screen received, so two quick changes do not overwrite each other.
  Future<void> _update(UserSettings Function(UserSettings) change) async {
    final repository = _repositories!.userSettings;
    await repository.save(change(await repository.get()));
  }

  Future<void> _setConsent(ConsentType type, bool granted) {
    final consents = _repositories!.consents;
    return granted ? consents.grant(type) : consents.revoke(type);
  }

  /// The medical card is only sent through the chat, so turning the chat
  /// off revokes it too.
  Future<void> _setAiChat(bool granted) async {
    await _setConsent(ConsentType.aiChat, granted);
    if (!granted) await _setConsent(ConsentType.aiContext, false);
  }

  Future<void> _pickRepeat(UserSettings settings) async {
    final l10n = AppLocalizations.of(context);
    final picked = await showOptionsSheet(
      context: context,
      title: l10n.settingsRepeat,
      options: _repeatIntervals(l10n),
      selected: settings.repeatReminderMinutes,
    );
    if (picked != null) {
      await _update((current) => current.copyWith(repeatReminderMinutes: picked.value));
    }
  }

  Future<void> _pickCheckInTime(UserSettings settings) async {
    final l10n = AppLocalizations.of(context);
    final picked = await showTimePicker(
      context: context,
      initialTime: settings.moodReminderTime,
      helpText: l10n.settingsMoodCheckInTime,
    );
    if (picked != null) await _update((current) => current.copyWith(moodReminderTime: picked));
  }

  VoidCallback? _linkAction(String? url) =>
      url == null ? null : () => openLink(context, Uri.parse(url));
}
