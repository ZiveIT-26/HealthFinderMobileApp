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
   `lib/l10n/app_sk.arb`. Texts with values use placeholders:
   `"sinceYear": "Since {year}"` plus an `@sinceYear` entry with its type.
2. Any build (or `flutter gen-l10n`) regenerates `lib/l10n/gen/`.
3. In a widget: `import '…/l10n/l10n.dart';` then `context.l10n.sinceYear(2015)`.
   A localized text cannot be `const`, so drop `const` on its widget.

## What is translated

The first-launch flow: language, welcome, sign-in, the setup steps, the
medical card entry sheets, the home address map and the "Finish setup"
reminder. The other screens (Home, chat, profile, medical card, settings) and
error texts from the network layer are still English.

The Slovak texts were written without a native speaker; have them reviewed.
