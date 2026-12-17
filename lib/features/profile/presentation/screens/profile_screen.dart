import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/auth/auth_controller.dart';
import '../../../../core/data/repositories.dart';
import '../../../../core/formatting/masking.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/mode/mode_variant.dart';
import '../../../../core/theme/granny_theme.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/icon_tile.dart';
import '../../../../core/widgets/design_scale.dart';
import '../../../../core/widgets/section_list.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../medical_card/presentation/widgets/medical_card_hero.dart';
import '../../data/models/personal_info.dart';
import '../../data/models/profile.dart';
import '../../data/profile_mock_data.dart';
import '../widgets/profile_sections.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Stream<Profile?>? _profile;

  /// For the display name set in the app.
  Stream<PersonalInfo>? _personalInfo;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_profile != null) return;
    final repositories = RepositoriesScope.of(context);
    _profile = repositories.profile.watch();
    if (repositories.currentUser.isSignedIn) {
      _personalInfo = repositories.personalInfo.watch();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ColoredBox(
      color: AppColors.canvas,
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Tab title, same size and padding as the chat header (in
            // granny mode the granny chat header's 28 px, at real size).
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screen,
                vertical: AppSpacing.s,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: context.isGrannyMode ? 48 : 36),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Semantics(
                    header: true,
                    child: context.isGrannyMode
                        ? UnscaledText(
                            child: Text(l10n.profileTitle, style: GrannyTextStyles.headerTitle),
                          )
                        : Text(l10n.profileTitle, style: AppTextStyles.pageTitle),
                  ),
                ),
              ),
            ),
            // Real text size, as the settings pages it leads to.
            Expanded(
              child: UnscaledText(
                child: StreamBuilder<Profile?>(
                  stream: _profile,
                  builder: (context, profile) => StreamBuilder<PersonalInfo>(
                    stream: _personalInfo,
                    builder: (context, personal) =>
                        _content(profile.data, personal.data?.displayName),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// [displayName] is the name set in the app; the Google name otherwise.
  Widget _content(Profile? profile, String? displayName) {
    final email = profile?.email;
    final l10n = AppLocalizations.of(context);
    return SectionList(
      children: [
        ProfileHero(
          name: displayName ?? profile?.name ?? l10n.profileNotSignedIn,
          subtitle: email == null ? '' : maskEmail(email),
          avatarUrl: profile?.avatarUrl,
          // Same tile as the emergency card badge below.
          action: IconTile(
            Icons.logout,
            tooltip: l10n.profileSignOut,
            onTap: authController.signOut,
          ),
        ),
        // Quick access to the emergency information.
        MedicalCardHero(
          onTap: () => context.push(AppRoutes.medicalCard),
        ),
        for (final group in ProfileMockData.groups(l10n)) ...[
          SectionTitle(group.title),
          for (final item in group.items) SettingsRow(item: item),
        ],
      ],
    );
  }
}
