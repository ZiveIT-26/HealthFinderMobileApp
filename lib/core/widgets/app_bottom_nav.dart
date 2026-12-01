import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';
import 'app_icon.dart';
import 'design_scale.dart';

/// Bottom navigation: Home / Chat / Profile.
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _items = [
    (icon: AppIcons.home, label: 'Home'),
    (icon: AppIcons.chat, label: 'Chat'),
    (icon: AppIcons.profile, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.white,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screen,
            vertical: AppSpacing.m,
          ),
          child: Row(
            spacing: AppSpacing.m,
            children: [
              for (var i = 0; i < _items.length; i++)
                Expanded(
                  child: _NavItem(
                    icon: _items[i].icon,
                    label: _items[i].label,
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
