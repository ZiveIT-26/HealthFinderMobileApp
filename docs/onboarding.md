# First-launch setup (onboarding)

Experimental (`try/onboarding`, not pushed). Design: Figma "First Launch /
Onboarding Flow" and "Onboarding additions", sign-in variants A1/A2.

## Flow

| Where | Screen | Required |
| --- | --- | --- |
| First launch on the device | Language (`/welcome`): the device language is preselected (English or Slovak; anything else → English). Picking it keeps "follow the system" | one tap |
| | Welcome (`/intro`, Figma "02 · Welcome"): "Get started" or "Log in", both go to Google sign-in | one tap |
| Not signed in | Sign in with Google (`/login`): what the app gets, terms checkbox; the Google button is disabled until it is ticked | yes |
| After sign-in | Permissions → About you → Home location (map) → Medical card (5 parts) → Preferences → Ready (`/onboarding`) | only the name; every other step has "Skip for now" |

The language and welcome screens are shown once per device (`welcomeSeen`);
later sign-ins start at sign-in. The name is filled in from Google and can be
changed, but not left empty: until it is saved, the name step cannot be
skipped and "Finish setup later" is not offered.

**Ready** (Figma "09 · Ready to begin") lists the parts; tapping one opens it
again (its steps in order, done or not), then returns to Ready.

Medications and the medication schedule join the flow with their epics: add
their steps to `OnboardingStep` and their section to `OnboardingSection`;
the progress bar and "STEP x OF n" follow.

## Leaving and coming back

Each answer is saved when the user taps **Continue** (list entries as soon as
their sheet is saved), and the step is marked done. **Skip for now** marks it
skipped. Nothing is kept only in memory, so:

| What happens | Next time |
| --- | --- |
| The app is closed or killed mid-way | It opens the first step not answered yet |
| **Finish setup later** (under every step) | The app opens Home; the setup is "settled" |
| Steps were skipped, or the setup was left early | Home shows **Finish setup · n**: opens the steps not done yet, skipped ones included |
| Every step done | The reminder disappears |
| "Delete my data" | The account starts the setup again |
| Sign-out, sign-in with another account | Progress is per account |

**Back** returns to the previous step of this visit; going back and changing
an answer saves it again. The system back button does the same. On the first
step after sign-in, Back asks "Use another account?" and signs out on yes
(answers already given stay with the account).

The data itself can always be edited later in Profile (Personal Information,
Medical Card with add/edit sheets, Settings), whether or not the setup was
finished.

## Storage

`OnboardingProgress` (statuses per step, `settled`) per account, as JSON in
the preference `onboardingProgress` (see `storage/preferences.md`). Device
storage because the router needs it before any screen opens; it holds no
personal data. The answers go to the usual places: `personal_info`,
`medical_card` and its lists, `user_settings`, `consents`.

The terms are accepted on the device before sign-in (`termsAcceptedVersion`)
and copied to the account's `consents` by `AccountService.signIn`.

## Permissions

Asked on **Continue** of the permissions step, only for switches that are
on: location (`LocationService.requestPermission`) and microphone (speech
recognition). Notifications are asked when reminders exist (no reminders yet).

## Code

| File | Role |
| --- | --- |
| `features/onboarding/data/onboarding_progress.dart` | Steps, sections, progress, `OnboardingStore` |
| `features/onboarding/presentation/onboarding_screen.dart` | Flow: current step, Back, Skip, Finish later; `StepNav` |
| `features/onboarding/presentation/steps/` | The steps |
| `features/onboarding/presentation/widgets/` | Layout from Figma, form controls, Home reminder |
| `features/medical_card/presentation/widgets/medical_entry_sheets.dart` | Add/edit sheets for the medical card lists (also on the Medical Card screen) |
| `core/router/app_router.dart` | `createAppRouter`: welcome → login → onboarding → home |

## Open questions

- The map in the home location step and the Home address screen share
  `HomeLocationPicker`.

- Existing users see the setup once after updating; "Finish setup later"
  skips it. Could be avoided by marking accounts with data as settled.
- Terms and Privacy Policy texts are not linked yet (`AppLinks`).
- The language choice is stored but the app is not localized yet.
