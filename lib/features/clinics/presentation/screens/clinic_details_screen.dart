import 'package:material_ui/material_ui.dart';

import '../../../../core/data/repositories.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/detail_page.dart';
import '../../../../core/widgets/section_list.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../ai_chat/data/models/chat_cache.dart';
import '../../data/clinic_info.dart';
import '../../data/clinic_links.dart';
import '../widgets/clinic_sections.dart';

/// A clinic the assistant found, read from the chat cache on this phone, so
/// it opens without a connection too. Built like the profile pages
/// (`DetailPage`, `SectionList`, `GroupedCard`).
class ClinicDetailsScreen extends StatefulWidget {
  const ClinicDetailsScreen({super.key, required this.clinicId});

  /// Local clinic id from the route: /chat/clinic/:clinicId
  final String clinicId;

  @override
  State<ClinicDetailsScreen> createState() => _ClinicDetailsScreenState();
}

class _ClinicDetailsScreenState extends State<ClinicDetailsScreen> {
  Future<CachedClinic?>? _clinic;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _clinic ??= RepositoriesScope.of(context).chatCache.clinic(widget.clinicId);
  }

  @override
  Widget build(BuildContext context) {
    return DetailPage(
      title: 'Clinic Details',
      realTextSize: true,
      body: FutureBuilder<CachedClinic?>(
        future: _clinic,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.colorBrand),
            );
          }
          final clinic = snapshot.data;
          return SectionList(
            children: clinic == null
                ? [
                    Text(
                      'This clinic is not saved on this phone. '
                      'Ask the assistant again to find it.',
                      style: AppTextStyles.body,
                    ),
                  ]
                : _sections(clinic),
          );
        },
      ),
    );
  }

  List<Widget> _sections(CachedClinic clinic) {
    final info = parseClinicInfo(clinic.additionalInfo);
    final source = clinicSource(clinic.url);
    return [
      ClinicHero(clinic: clinic),
      ClinicActions(clinic: clinic),
      const SectionTitle('Contact information'),
      ClinicContacts(clinic: clinic),
      if (info.isNotEmpty) ...[
        const SectionTitle('Details'),
        ClinicInfo(parts: info),
      ],
      if (source != null) ...[
        const SectionTitle('Information source'),
        ClinicSourceCard(source: source),
      ],
    ];
  }
}
