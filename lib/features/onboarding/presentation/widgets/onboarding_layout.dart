import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';

import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/gradient_surface.dart';
import '../../data/onboarding_progress.dart';

/// One screen of the first-launch setup (Figma "First Launch / Onboarding
/// Flow"): brand and "STEP x OF n", the progress bar, a step card with a
/// title, the scrolling form, and at the bottom Back / Skip, the main
/// button and a footnote.
class OnboardingLayout extends StatelessWidget {
  const OnboardingLayout({
    super.key,
    required this.section,
    required this.kicker,
    required this.title,
    required this.description,
    required this.children,
    required this.primary,
    this.onBack,
    this.backLabel,
    this.onSkip,
    this.skipLabel,
    this.footnote,
  });

  final OnboardingSection section;

  /// Small text above the title, e.g. "STEP 3 • MEDICAL CARD 2/5".
  final String kicker;
  final String title;
  final String description;
  final List<Widget> children;

  /// The main action, usually [OnboardingLayout.continueButton].
  final Widget primary;

  /// Null hides "Back".
  final VoidCallback? onBack;

  /// Null: "Back" in the app language.
  final String? backLabel;

  /// Null hides "Skip for now" (the step is required).
  final VoidCallback? onSkip;

  /// Null: "Skip for now" in the app language.
  final String? skipLabel;

  /// Under the main button: a text, or a link such as "Finish setup later".
  final Widget? footnote;

  static const _sections = OnboardingSection.values;

  /// Step card backgrounds, one per section, from the Home widget set.
  static CardBackground _background(OnboardingSection section) =>
      switch (section) {
        OnboardingSection.account => AppGradients.ai,
        OnboardingSection.aboutYou => AppGradients.weather,
        OnboardingSection.medicalCard => AppGradients.mood,
        OnboardingSection.preferences => AppGradients.medications,
      };

  /// "Continue" in the brand color, full width. [onTap] null disables it.
  /// [label] null: "Continue" in the app language.
  static Widget continueButton({String? label, VoidCallback? onTap}) => Builder(
    builder: (context) => AppButton.text(
      label ?? context.l10n.continueLabel,
      size: AppButtonSize.large,
      expanded: true,
      onTap: onTap,
    ),
  );

  /// Footnote text in the Figma style.
  static Widget note(String text) => Text(
    text,
    textAlign: TextAlign.center,
    style: AppTextStyles.body.copyWith(color: OnboardingColors.mutedText),
  );

  @override
  Widget build(BuildContext context) {
    final number = section.index + 1;
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'HealthFinder',
                          style: AppTextStyles.title.copyWith(fontSize: 21),
                        ),
                      ),
                      Text(
                        context.l10n.stepOfTotal(number, _sections.length),
                        style: AppTextStyles.label.copyWith(
                          color: AppColors.colorPressed,
                          fontSize: 13,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  _ProgressBar(current: number, total: _sections.length),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.fromLTRB(24, 22, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _StepCard(
                      background: _background(section),
                      kicker: kicker,
                      title: title,
                      description: description,
                    ),
                    const SizedBox(height: 22),
                    ...children,
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      if (onBack != null)
                        _TextLink(
                          '‹  ${backLabel ?? context.l10n.back}',
                          onTap: onBack,
                        ),
                      const Spacer(),
                      if (onSkip != null)
                        _TextLink(
                          skipLabel ?? context.l10n.skipForNow,
                          onTap: onSkip,
                        ),
                    ],
                  ),
                  const Divider(height: 1, color: OnboardingColors.separator),
                  const SizedBox(height: 18),
                  primary,
                  const SizedBox(height: 6),
                  ?footnote,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Colors of the onboarding Figma that the app theme does not name.
abstract final class OnboardingColors {
  static const mutedText = Color(0xFF535965);
  static const separator = Color(0xFFD9D3E1);
  static const fieldBorder = Color(0xFFA79AB7);
  static const progressEmpty = Color(0xFFF2E6F5);
  static const progressBorder = Color(0xFF9670AA);
  static const progressDone = Color(0xFF503264);
}

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.current, required this.total});

  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: context.l10n.stepOfTotalA11y(current, total),
      child: Row(
        spacing: 8,
        children: [
          for (var i = 1; i <= total; i++)
            Expanded(
              child: Container(
                height: 7,
                decoration: BoxDecoration(
                  color: i <= current
                      ? OnboardingColors.progressDone
                      : OnboardingColors.progressEmpty,
                  borderRadius: BorderRadius.circular(3.5),
                  border: i <= current
                      ? null
                      : Border.all(
                          color: OnboardingColors.progressBorder,
                          width: 1.2,
                        ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.background,
    required this.kicker,
    required this.title,
    required this.description,
  });

  final CardBackground background;
  final String kicker;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return GradientSurface(
      background: background,
      padding: const EdgeInsets.fromLTRB(18, 15, 18, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            kicker,
            style: AppTextStyles.label.copyWith(
              color: AppColors.colorPressed,
              fontSize: 13,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: AppTextStyles.heroName.copyWith(fontSize: 24, height: 1.3),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: AppTextStyles.body.copyWith(
              fontSize: 15.5,
              height: 1.4,
              color: OnboardingColors.mutedText,
            ),
          ),
        ],
      ),
    );
  }
}

class _TextLink extends StatelessWidget {
  const _TextLink(this.label, {required this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 44),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Align(
            widthFactor: 1,
            child: Text(
              label,
              style: AppTextStyles.label.copyWith(
                fontSize: 16,
                color: AppColors.colorPressed,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
