# Granny mode

A second variant of the screens for older users: larger text and controls,
fewer things per screen, simpler flows. Design: Figma page
"11 · Screen Granymode".

Users see it as **"Easy view"**: that is the only name in the UI (Settings,
any future texts and translations). "Granny mode" is the internal name for
code, branches and design, and is never shown to users.

The user turns it on in Settings → App preferences → "Easy view". It is a
device setting (`AppPreferences.grannyMode`, see
[storage/preferences.md](storage/preferences.md)), so it is known before
sign-in and shared by every account on the phone.

- [How it works](#how-it-works)
- [Accessibility rules](#accessibility-rules)
- [Shared granny tokens and widgets](#shared-granny-tokens-and-widgets)
- [Adding a granny variant of a screen](#adding-a-granny-variant-of-a-screen)
- [What to reuse, what not to copy](#what-to-reuse-what-not-to-copy)
- [Branches](#branches)
- [Checklist](#checklist)

## How it works

| File | Role |
|---|---|
| `lib/core/storage/app_preferences.dart` | `grannyMode` / `setGrannyMode`: the stored switch |
| `lib/core/mode/mode_variant.dart` | `ModeVariant` widget and `context.isGrannyMode` |
| `lib/core/router/app_router.dart` | Every screen is built through `ModeVariant` |
| `lib/features/profile/presentation/screens/settings_screen.dart` | The switch in Settings |

`ModeVariant` builds the granny variant when the mode is on and the screen
has one, otherwise the standard screen. A screen without a granny variant
looks the same in both modes, so variants can be added one by one.

Switching the mode rebuilds the open screens at once (`SettingsScope`
notifies them). The state of a screen that changes variant is lost (for
example, an unsaved form), the data in the database is not.

## Accessibility rules

Granny screens follow WCAG 2.2 AAA for mobile apps:

| Rule | How |
|---|---|
| Text contrast at least 7:1, large text 4.5:1 | Only `GrannyColors.ink` / `text` for text; brand text on `GrannyColors.soft` uses `actionOnSoft` (`actionPurple` is only 6.8:1 there) |
| UI parts at least 3:1 | Fields and tappable white rows have the `GrannyColors.outline` border (4.7:1) |
| Targets at least 44 × 44 | `GrannyIconButton` 48, `GrannyButton` and fields 55 high |
| Text up to 200% | Real text size (`UnscaledText`) + system font size; no fixed heights, labels wrap instead of being cut |
| Line height 1.5 | `GrannyTextStyles.body` 18/27, the smallest text 16/24 |
| VoiceOver / TalkBack | Headings marked (`GrannyHeading`), icon buttons need a tooltip, rows read as one item (`MergeSemantics`), progress and errors in a live region |
| Visible focus | `GrannyTappable` draws a 3 px ring on keyboard / switch focus |
| Not by color only | State in words: "You" / "Assistant", "On" / "Off", "Listening…", "Writing an answer…" |
| Animations can be off | `context.motion(...)` gives zero when the system turns animations off; spinners are hidden then |
| Close to the standard design | Same layout, gradients and components as the standard screen, larger. Removed only what breaks the rules: the mascot, irregular shapes (one radius on every corner), small text on gradients too dark for 7:1 (moved to a white panel), small inline links (whole rows or buttons) |

## Shared granny tokens and widgets

| File | What |
|---|---|
| `lib/core/theme/granny_theme.dart` | `GrannyColors`, `GrannySizes`, `GrannyTextStyles` |
| `lib/core/mode/reduced_motion.dart` | `context.reduceMotion`, `context.motion(duration)` |
| `lib/core/widgets/granny/granny_tappable.dart` | Tappable surface with the focus ring |
| `lib/core/widgets/granny/granny_button.dart` | `GrannyButton` (filled / soft / outlined), `GrannyIconButton` |
| `lib/core/widgets/granny/granny_text_field.dart` | `GrannyTextField` with a visible label |
| `lib/core/widgets/granny/granny_layout.dart` | `GrannyCard`, `GrannyHeading`, `GrannyPageHeader`, `GrannyLabeledValue` |
| `lib/core/widgets/granny/granny_question_composer.dart` | Question field + voice + "Send question", granny Home and granny chat |
| `lib/core/widgets/link_line.dart` | `LinkLine` / `InfoLine`: underlined links and info rows, sized by the mode |
| `lib/core/widgets/app_bottom_nav.dart` | The bottom navigation switches to the granny tab bar itself (`context.isGrannyMode`) |
| `lib/core/links/open_link.dart` | `openLink`, `phoneUri`, `mapsUri`, ... (both variants) |

Shared by both modes (sized by `context.isGrannyMode`, no granny copy):
`PageHeader` (shows `GrannyPageHeader`), `SectionTitle`, `CardTile` and the
settings tiles, `LabeledField`, `ChoiceGroup` (outline and a check mark on
the selected choice), `IconTile`, `ProfileHero`, `SettingsRow`,
`MedicalCardHero`, the options sheet and the delete dialogs. Screens built
from them (Profile, Settings) need no granny copy; Personal information and
the medical card get the larger headers, titles and tiles too.
`DoctorCard`, `ContactLinks` / `ClinicSummaryLines` / `SourceLink`
(`features/clinics/presentation/widgets/contact_links.dart`), `ClinicLoader`,
`showChatHistoryDrawer` (opens the granny drawer in granny mode).

## Adding a granny variant of a screen

Example: Home.

1. **Create the screen** next to the standard one, in a `granny/` folder:

   ```
   lib/features/home/presentation/screens/granny/home_granny_screen.dart
   ```

   Class name: the standard name + `Granny`: `HomeGrannyScreen`.
   Widgets used only by the granny variant go to
   `lib/features/home/presentation/widgets/granny/`.

2. **Plug it into the router** (`app_router.dart`), in the existing
   `ModeVariant` of the route:

   ```dart
   GoRoute(
     path: AppRoutes.home,
     builder: (context, state) => ModeVariant(
       standard: (_) => const HomeScreen(),
       granny: (_) => const HomeGrannyScreen(),
     ),
   ),
   ```

   Do not add new routes or route names for the variant: links,
   `context.go(...)` and the bottom navigation keep working in both modes.

3. **Inside shared widgets** (a card or a row used by both variants), branch
   on `context.isGrannyMode` only for small differences (a size, a hidden
   line). When the differences grow, make a separate granny widget instead.

   ```dart
   final big = context.isGrannyMode;
   Text(title, style: big ? AppTextStyles.title : AppTextStyles.label);
   ```

4. **Update this file**: add the screen to the [list below](#screens).

## What to reuse, what not to copy

The granny variant is a different layout over the same app.

| Reuse as is | Write anew |
|---|---|
| Repositories, controllers, models (`MedicalCardRepository`, `MoodController`, ...) | The screen layout |
| Routes, navigation, `DetailPage`, `SectionList` | Granny-only widgets in `widgets/granny/` |
| Form widgets (`LabeledField`, `ChoiceGroup`, `PickerField`), sheets | |
| Tokens: `AppColors`, `AppSpacing`, `AppRadius`, `AppTextStyles` | New tokens only when the design needs sizes that do not exist yet; add them to the token files, not into the screen |

Never copy a whole standard screen with its logic into the granny one: the
logic would then have to be fixed twice. If both variants need the same
logic, move it to a controller first and use it from both.

Text: screens of both variants use real text size where the standard screen
does (`UnscaledText`, `DetailPage(realTextSize: true)`), see
`lib/core/widgets/design_scale.dart`.

## Branches

- `feature/granny-mode` is the base: the switch, `ModeVariant` and this
  document. It is merged into `main` once the base is reviewed.
- One branch per screen variant, from `feature/granny-mode`:
  `feature/granny-<screen>` (`feature/granny-home`,
  `feature/granny-chat`, ...).
- A screen branch changes its own feature folder, its line in
  `app_router.dart` and its line in [Screens](#screens). Changes to shared
  code (`core/`, tokens) go to `feature/granny-mode` first, so the other
  screen branches get them too.
- Before opening a pull request, merge the current `feature/granny-mode`
  into the screen branch; the pull request targets `feature/granny-mode`.

## Checklist

- [ ] The screen is in `screens/granny/`, named `<Name>GrannyScreen`
- [ ] It reads and writes through the same repositories/controllers as the
      standard one; no copied logic
- [ ] Plugged in through `granny:` of the route's `ModeVariant`; no new route
- [ ] Turning the mode on and off on that screen works
- [ ] Added to [Screens](#screens)

## Screens

| Screen | Standard | Granny variant |
|---|---|---|
| Home | `HomeScreen` | `HomeGrannyScreen` |
| AI chat (+ history) | `AiChatScreen` | `AiChatGrannyScreen` (history: `ChatHistoryGrannyDrawer`) |
| Clinic details | `ClinicDetailsScreen` | `ClinicDetailsGrannyScreen` |
| Profile | `ProfileScreen` | same screen, mode-aware widgets |
| Medical card | `MedicalCardScreen` | — |
| Personal information | `PersonalInfoScreen` | — |
| Settings | `SettingsScreen` | same screen, mode-aware widgets |
| Home location | `HomeLocationScreen` | — |
