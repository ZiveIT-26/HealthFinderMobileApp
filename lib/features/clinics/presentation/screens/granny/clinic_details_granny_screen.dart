import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/granny_theme.dart';
import '../../../../../core/widgets/design_scale.dart';
import '../../../../../core/widgets/granny/granny_layout.dart';
import '../../../data/clinic_mock_data.dart';
import '../../widgets/granny/clinic_granny_sections.dart';

/// Clinic details, granny variant ("Easy view"): the standard page with
/// larger text and targets. Same data as `ClinicDetailsScreen`.
class ClinicDetailsGrannyScreen extends StatelessWidget {
  const ClinicDetailsGrannyScreen({super.key, required this.clinicId});

  /// Clinic id from the route: /chat/clinic/:clinicId
  final String clinicId;

  @override
  Widget build(BuildContext context) {
    final clinic = ClinicMockData.byId(clinicId);

    return Scaffold(
      backgroundColor: GrannyColors.surface,
      body: SafeArea(
        child: UnscaledText(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const GrannyPageHeader(title: 'Clinic Details'),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(
                    GrannySizes.screen,
                    GrannySizes.gapSmall,
                    GrannySizes.screen,
                    40,
                  ),
                  children: [
                    for (final section in [
                      ClinicGrannyHero(clinic: clinic),
                      ClinicGrannyActions(clinic: clinic),
                      const GrannyHeading('About the clinic'),
                      Text(clinic.about, style: GrannyTextStyles.body),
                      const GrannyHeading('Contact information'),
                      ClinicGrannyContacts(clinic: clinic),
                      const GrannyHeading('Opening hours'),
                      ClinicGrannyOpeningHours(hours: clinic.openingHours),
                      const GrannyHeading('Information source'),
                      ClinicGrannySource(clinic: clinic),
                    ])
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: section,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
