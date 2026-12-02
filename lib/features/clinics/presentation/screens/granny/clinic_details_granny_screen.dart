import 'package:material_ui/material_ui.dart';

import '../../../../../core/data/repositories.dart';
import '../../../../../core/theme/granny_theme.dart';
import '../../../../../core/widgets/design_scale.dart';
import '../../../../../core/widgets/granny/granny_layout.dart';
import '../../../../ai_chat/data/models/chat_cache.dart';
import '../../../data/clinic_info.dart';
import '../../../data/clinic_links.dart';
import '../../widgets/granny/clinic_granny_sections.dart';

/// Clinic details, granny variant ("Easy view"): the standard page with
/// larger text and targets. Reads the same clinic from the chat cache as
/// `ClinicDetailsScreen`, so it opens offline too.
class ClinicDetailsGrannyScreen extends StatefulWidget {
  const ClinicDetailsGrannyScreen({super.key, required this.clinicId});

  /// Local clinic id from the route: /chat/clinic/:clinicId
  final String clinicId;

  @override
  State<ClinicDetailsGrannyScreen> createState() => _ClinicDetailsGrannyScreenState();
}

class _ClinicDetailsGrannyScreenState extends State<ClinicDetailsGrannyScreen> {
  Future<CachedClinic?>? _clinic;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _clinic ??= RepositoriesScope.of(context).chatCache.clinic(widget.clinicId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GrannyColors.canvas,
      body: SafeArea(
        child: UnscaledText(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const GrannyPageHeader(title: 'Clinic Details'),
              Expanded(
                child: FutureBuilder<CachedClinic?>(
                  future: _clinic,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState != ConnectionState.done) {
                      return Center(
                        child: Text('Loading…', style: GrannyTextStyles.body),
                      );
                    }
                    final clinic = snapshot.data;
                    return ListView(
                      padding: const EdgeInsets.fromLTRB(
                        GrannySizes.screen,
                        GrannySizes.gapSmall,
                        GrannySizes.screen,
                        40,
                      ),
                      children: [
                        for (final section in clinic == null ? _notFound() : _sections(clinic))
                          Padding(
                            padding: const EdgeInsets.only(bottom: GrannySizes.gap),
                            child: section,
                          ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _notFound() => [
        Text(
          'This clinic is not saved on this phone. Ask the assistant again to find it.',
          style: GrannyTextStyles.body,
        ),
      ];

  List<Widget> _sections(CachedClinic clinic) {
    final now = DateTime.now();
    final info = parseClinicInfo(clinic.additionalInfo);
    final source = clinicSource(clinic.url);
    return [
      ClinicGrannyHero(clinic: clinic, today: openingToday(info, now)),
      ClinicGrannyActions(clinic: clinic),
      const GrannyHeading('Contact information'),
      ClinicGrannyContacts(clinic: clinic),
      if (info.isNotEmpty) ...[
        const GrannyHeading('Details'),
        ClinicGrannyInfo(parts: info, now: now),
      ],
      if (source != null) ...[
        const GrannyHeading('Information source'),
        ClinicGrannySource(source: source),
      ],
    ];
  }
}
