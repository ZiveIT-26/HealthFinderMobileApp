import 'package:material_ui/material_ui.dart';

import '../mode/mode_variant.dart';
import '../theme/granny_theme.dart';
import '../theme/theme.dart';
import '../../l10n/app_localizations.dart';
import 'app_icon.dart';
import 'design_scale.dart';
import 'granny/granny_tappable.dart';

/// Bottom navigation: Home / Chat / Profile. In Granny mode it is the
/// larger bar of Figma "12 · Granymode" (Main navigation).
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static List<({AppIcons icon, String label})> _items(AppLocalizations l10n) => [
        (icon: AppIcons.home, label: l10n.navHome),
        (icon: AppIcons.chat, label: l10n.navChat),
        (icon: AppIcons.profile, label: l10n.navProfile),
      ];

  @override
  Widget build(BuildContext context) {
    final granny = context.isGrannyMode;
    final items = _items(AppLocalizations.of(context));
    return ColoredBox(
      color: AppColors.white,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: granny
              ? const EdgeInsets.symmetric(horizontal: 16, vertical: 14)
              : const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screen,
                  vertical: AppSpacing.m,
                ),
          child: Row(
            spacing: AppSpacing.m,
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: granny
                      ? _GrannyNavItem(
                          icon: items[i].icon,
                          label: items[i].label,
                          isActive: i == currentIndex,
                          onTap: () => onTap(i),
                        )
                      : _NavItem(
                          icon: items[i].icon,
                          label: items[i].label,
                          isActive: i == currentIndex,
                          onTap: () => onTap(i),
                        ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Granny tab (Figma "Home tab"): 30 px icon, 18 px label, soft purple
/// when current. The current tab also has a bold label and is announced
/// as selected, so it is not shown by the background color alone.
class _GrannyNavItem extends StatelessWidget {
  const _GrannyNavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final AppIcons icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isActive,
      label: label,
      excludeSemantics: true,
      child: GrannyTappable(
        onTap: onTap,
        color: isActive ? GrannyColors.soft : Colors.transparent,
        borderRadius: AppRadius.field,
        padding: const EdgeInsets.all(AppSpacing.s),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.xxs,
          children: [
            AppIcon(icon, size: 30, color: GrannyColors.ink),
            // One word per tab: at very large system text it shrinks to the
            // tab width instead of being cut off.
            UnscaledText(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  style: GrannyTextStyles.tab.copyWith(
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final AppIcons icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.field);
    return Material(
      color: isActive ? AppColors.purpleSoft : Colors.transparent,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.xxs,
            children: [
              SizedBox.square(
                dimension: 24,
                child: AppIcon(icon, size: 20, color: AppColors.ink),
              ),
              // Real text size: the labels are small already.
              UnscaledText(child: Text(label, style: AppTextStyles.meta)),
            ],
          ),
        ),
      ),
    );
  }
}
