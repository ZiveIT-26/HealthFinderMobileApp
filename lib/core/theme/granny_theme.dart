import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

// Granny mode tokens (Figma "12 · Granymode", Home). Targets WCAG 2.2 AAA:
// text contrast at least 7:1, UI parts at least 3:1, targets at least 48 px,
// reading text 18-20 px with 1.5 line height. See docs/granny-mode.md.

/// Colors of the granny screens. Contrast is given on white.
abstract final class GrannyColors {
  /// Headings and main text: 15.5:1.
  static const ink = Color(0xFF212334);

  /// Secondary text: 12.8:1. No lighter gray is used for text.
  static const text = Color(0xFF313046);

  /// Filled buttons; white text on it is 9.3:1.
  static const action = AppColors.actionPurple;

  /// Brand text and icons on [soft]. [action] is only 6.8:1 there.
  static const actionOnSoft = AppColors.actionPurplePressed;

  /// Soft buttons, the selected tab, the user's messages.
  static const soft = AppColors.purpleSoft;

  /// Outline of fields and tappable rows: 4.7:1 (UI parts need 3:1).
  static const outline = Color(0xFF7A6E8C);

  /// Keyboard / switch-access focus ring.
  static const focus = ink;

  /// Links and phone numbers: 8:1.
  static const link = AppColors.actionBlue;

  static const surface = AppColors.white;
  static const canvas = AppColors.canvas;
}

/// Sizes of the granny screens.
abstract final class GrannySizes {
  // Tap sizes, three steps only:
  //   target 48  - icon buttons, header buttons, links, chips, tabs;
  //   control 55 - buttons, fields, choices, a button next to a field;
  //   row 64     - list rows with a title and a subtitle.

  /// Smallest tap target: icon buttons, header buttons, links, chips.
  static const double target = 48;

  /// Buttons and text fields (Figma: "Send question", "Base field").
  static const double control = 55;

  /// A tappable list row (medical card entries, chat history).
  static const double row = 64;

  static const double icon = 24;
  static const double screen = 16;
  static const double gap = 16;
  static const double gapSmall = 8;

  static const double buttonRadius = 8;
  static const double fieldRadius = 14;
  static const double cardRadius = 16;

  static const double outlineWidth = 1.5;
  static const double focusWidth = 3;
}

/// Typography of the granny screens. Font: Inter, as the rest of the app.
/// Reading text has 1.5 line height.
abstract final class GrannyTextStyles {
  static TextStyle _inter(double size, double lineHeight, FontWeight weight, Color color) =>
      GoogleFonts.inter(
        fontSize: size,
        height: lineHeight / size,
        fontWeight: weight,
        color: color,
      );

  /// "HealthFinder" logo of the granny Home (Figma: 32 Bold, tracked).
  static TextStyle get logo =>
      _inter(32, 40, FontWeight.w700, GrannyColors.ink).copyWith(letterSpacing: -0.64);

  /// Screen header title next to 48 px buttons: "HealthFinder AI" (28/34
  /// SemiBold, as the granny Home widget titles).
  static TextStyle get headerTitle => _inter(28, 34, FontWeight.w600, GrannyColors.ink);

  /// Page title: "AI Health Assistant", "Clinic details" (26/36 Bold).
  static TextStyle get title => _inter(26, 36, FontWeight.w700, GrannyColors.ink);

  /// Section heading: "Try asking", "Opening hours" (22/32 Bold).
  static TextStyle get heading => _inter(22, 32, FontWeight.w700, GrannyColors.ink);

  /// Strong line: names, row titles (20/30 SemiBold).
  static TextStyle get strong => _inter(20, 30, FontWeight.w600, GrannyColors.ink);

  /// Reading text: messages, descriptions (18/27 Regular).
  static TextStyle get body => _inter(18, 27, FontWeight.w400, GrannyColors.ink);

  /// Field label above a value: "Address", "You" (18/27 Bold).
  static TextStyle get label => _inter(18, 27, FontWeight.w700, GrannyColors.ink);

  /// Button text (20/27 Bold, as Figma "Send question").
  static TextStyle get button => _inter(20, 27, FontWeight.w700, GrannyColors.ink);

  /// Bottom navigation label: "Home", "Chat" (18/24 Medium, Figma
  /// "Main navigation"). The current tab is Bold.
  static TextStyle get tab => _inter(18, 24, FontWeight.w500, GrannyColors.ink);

  /// Tappable text: a phone, an email, an address (18/27 SemiBold,
  /// underlined, dark brand: 7:1 or more on white and the card gradients).
  static TextStyle get link => _inter(18, 27, FontWeight.w600, GrannyColors.actionOnSoft).copyWith(
        decoration: TextDecoration.underline,
        decorationColor: GrannyColors.actionOnSoft,
      );

  /// Small notes: dates, sources, disclaimers. The smallest text (16/24).
  static TextStyle get meta => _inter(16, 24, FontWeight.w400, GrannyColors.text);
}
