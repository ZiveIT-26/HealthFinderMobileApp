# Localization

English and Slovak. Flutter `gen-l10n` (`l10n.yaml`).

## Which language

- First launch: the language screen preselects the device language
  (English or Slovak; any other → English). Picking it keeps "follow the
  device"; picking the other one stores it.
- Settings → Language: System / English / Slovenčina.
- Stored in the preference `locale` (`null` = follow the device).
  `App` passes it to `MaterialApp.locale`, so a change applies at once.
- Built-in widgets (date picker, dialogs) come translated through
  `GlobalMaterialLocalizations.delegates` from `material_ui`.

## Adding or changing a text

1. Add the key to `lib/l10n/app_en.arb` (the template) and to
   `lib/l10n/app_sk.arb`. A key starts with its feature: `common…` (shared),
   `auth…`, `onboarding…`, `registration…`, `medical…`, `chat…`, `settings…`
   and so on. Reuse an existing key when the text and its meaning are the
   same. Texts with values use placeholders: `"medicalSince": "Since {year}"`
   plus an `@medicalSince` entry with its type.
2. Any build (or `flutter gen-l10n`) regenerates `lib/l10n/app_localizations*.dart`.
3. In a widget: `import '…/l10n/app_localizations.dart';`, then
   `final l10n = AppLocalizations.of(context);` and `l10n.medicalSince(2015)`.
   A localized text cannot be `const`, so drop `const` on its widget.

## What is translated

The app screens and the first-launch flow (language, welcome, sign-in, the
setup steps and the "Finish setup" reminder).

The Slovak texts were written without a native speaker; have them reviewed.
