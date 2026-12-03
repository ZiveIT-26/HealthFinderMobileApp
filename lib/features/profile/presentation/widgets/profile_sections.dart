import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/mode/mode_variant.dart';
import '../../../../core/theme/granny_theme.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/icon_tile.dart';
import '../../../../core/widgets/surface_card.dart';
import '../../data/profile_mock_data.dart';

/// Top card with avatar, name, subtitle and an optional [action] button,
/// on a plain soft purple background.
class ProfileHero extends StatelessWidget {
  const ProfileHero({
    super.key,
    required this.name,
    required this.subtitle,
    this.avatarUrl,
    this.action,
  });

  final String name;
  final String subtitle;
  final Widget? action;

  /// Google profile photo; the placeholder icon is shown without it or offline.
  final String? avatarUrl;

  @override
  Widget build(BuildContext context) {
    final granny = context.isGrannyMode;
    final avatar = granny ? 64.0 : 56.0;
    return SurfaceCard(
      color: AppColors.colorSoft,
      padding: const EdgeInsets.all(AppSpacing.l),
      child: Row(
        spacing: AppSpacing.m,
        children: [
          Container(
            width: avatar,
            height: avatar,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(AppRadius.field),
            ),
            child: avatarUrl == null
                ? const _AvatarPlaceholder()
                : Image.network(
                    avatarUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => const _AvatarPlaceholder(),
                  ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xxs,
              children: [
                Text(name, style: granny ? GrannyTextStyles.title : AppTextStyles.heroName),
                Text(subtitle, style: granny ? GrannyTextStyles.body : AppTextStyles.body),
              ],
            ),
          ),
          ?action,
        ],
      ),
    );
  }
}

class _AvatarPlaceholder extends StatelessWidget {
  const _AvatarPlaceholder();

  @override
  Widget build(BuildContext context) =>
      const Icon(Icons.person_outline, size: 20, color: AppColors.colorBrand);
}

/// Settings row: icon tile, title, subtitle and a chevron.
class SettingsRow extends StatelessWidget {
  const SettingsRow({super.key, required this.item});

  final SettingsItem item;

  @override
  Widget build(BuildContext context) {
    final route = item.route;
    final granny = context.isGrannyMode;

    return SurfaceCard(
      onTap: route == null ? null : () => context.push(route),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.card,
        vertical: AppSpacing.l,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: granny ? IconTile.grannySize : IconTile.size),
        child: Row(
          spacing: AppSpacing.m,
          children: [
            IconTile(item.icon, color: AppColors.colorSoft),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.xxs,
                children: [
                  Text(item.title, style: granny ? GrannyTextStyles.strong : AppTextStyles.label),
                  Text(
                    item.subtitle,
                    style: granny
                        ? GrannyTextStyles.body.copyWith(color: GrannyColors.text)
                        : AppTextStyles.body,
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, size: granny ? 28 : 20, color: AppColors.ink),
          ],
        ),
      ),
    );
  }
}
