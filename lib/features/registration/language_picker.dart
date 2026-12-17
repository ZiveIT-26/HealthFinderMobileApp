import 'package:health_finder/core/widgets/app_button.dart';

import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_text_styles.dart';
import '../../l10n/app_localizations.dart';

/// The device language if the app supports it, otherwise English.
Locale systemLanguage() {
  final code = WidgetsBinding.instance.platformDispatcher.locale.languageCode;
  final supported = LanguagePicker.defaultOptions.map(
    (o) => o.locale.languageCode,
  );
  return Locale(supported.contains(code) ? code : 'en');
}

/// "Preferred language" heading + one [ChoiceButton] per supported locale.
///
/// [selected] (the device language on first launch) is shown filled and the
/// others soft, so one tap on it keeps the phone's language.
class LanguagePicker extends StatelessWidget {
  const LanguagePicker({
    super.key,
    required this.onSelected,
    this.heading,
    this.options = defaultOptions,
    this.selected,
  });

  final ValueChanged<Locale> onSelected;
  /// Defaults to the localized "Preferred language".
  final String? heading;
  final List<LanguageOption> options;
  final Locale? selected;

  static const defaultOptions = <LanguageOption>[
    LanguageOption(label: 'English', locale: Locale('en')),
    LanguageOption(label: 'Slovenčina', locale: Locale('sk')),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          heading ?? AppLocalizations.of(context).registrationLanguageHeading,
          textAlign: TextAlign.center,
          style: AppTextStyles.caption,
        ),
        const SizedBox(height: 9), // heading box 32px -> buttons start at 41px
        for (var i = 0; i < options.length; i++) ...[
          if (i > 0) const SizedBox(height: 12),
          AppButton(
            variant:
                selected == null ||
                    selected!.languageCode == options[i].locale.languageCode
                ? AppButtonVariant.filled
                : AppButtonVariant.soft,
            leading: selected?.languageCode == options[i].locale.languageCode
                ? const Icon(Icons.check_rounded)
                : null,
            child: Text(options[i].label),
            onTap: () => onSelected(options[i].locale),
          ),
        ],
      ],
    );
  }
}

class LanguageOption {
  const LanguageOption({required this.label, required this.locale});

  /// Shown in the language's own name, so it is never translated.
  final String label;
  final Locale locale;
}
