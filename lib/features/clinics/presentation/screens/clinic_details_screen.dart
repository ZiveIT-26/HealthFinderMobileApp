import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/detail_page.dart';
import '../../../../core/widgets/section_list.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../ai_chat/data/models/chat_cache.dart';
import '../../data/clinic_info.dart';
import '../../data/clinic_links.dart';
import '../widgets/clinic_loader.dart';
import '../widgets/clinic_sections.dart';

/// A clinic the assistant found, read from the chat cache on this phone, so
/// it opens without a connection too. Built like the profile pages
/// (`DetailPage`, `SectionList`, `GroupedCard`).
class ClinicDetailsScreen extends StatelessWidget {
  const ClinicDetailsScreen({super.key, required this.clinicId});

  /// Local clinic id from the route: /chat/clinic/:clinicId
  final String clinicId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return DetailPage(
      title: l10n.clinicDetailsTitle,
      realTextSize: true,
      body: ClinicLoader(
        clinicId: clinicId,
        loading: const Center(
          child: CircularProgressIndicator(color: AppColors.colorBrand),
        ),
        builder: (context, clinic) => SectionList(
          children: clinic == null
              ? [Text(l10n.clinicNotFound, style: AppTextStyles.body)]
              : _sections(l10n, clinic),
        ),
      ),
    );
  }

  List<Widget> _sections(AppLocalizations l10n, CachedClinic clinic) {
    final info = parseClinicInfo(clinic.additionalInfo);
    final source = clinicSource(clinic.url);
    return [
      ClinicHero(clinic: clinic),
      ClinicActions(clinic: clinic),
      SectionTitle(l10n.clinicSectionContact),
      ClinicContacts(clinic: clinic),
      if (info.isNotEmpty) ...[
        SectionTitle(l10n.clinicSectionDetails),
        ClinicInfo(parts: info),
      ],
      if (source != null) ...[
        SectionTitle(l10n.clinicSectionSource),
        ClinicSourceCard(source: source),
      ],
    ];
  }
}
