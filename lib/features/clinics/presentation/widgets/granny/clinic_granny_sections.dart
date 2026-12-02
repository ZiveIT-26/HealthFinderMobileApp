import 'package:material_ui/material_ui.dart';

import '../../../../../core/links/open_link.dart';
import '../../../../../core/theme/granny_theme.dart';
import '../../../../../core/theme/theme.dart';
import '../../../../../core/widgets/content_card.dart';
import '../../../../../core/widgets/granny/granny_button.dart';
import '../../../../../core/widgets/granny/granny_layout.dart';
import '../../../data/clinic_mock_data.dart';

/// Top card: the standard hero (same light gradient, 10:1 or more for the
/// text) at granny size.
class ClinicGrannyHero extends StatelessWidget {
  const ClinicGrannyHero({super.key, required this.clinic});

  final ClinicDetails clinic;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(GrannySizes.gap),
      decoration: BoxDecoration(
        gradient: AppGradients.detailHero,
        borderRadius: BorderRadius.circular(22),
      ),
      child: MergeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            Text(
              clinic.kicker.toUpperCase(),
              style: GrannyTextStyles.meta.copyWith(
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
                color: GrannyColors.action,
              ),
            ),
            GrannyHeading(clinic.name),
            Text(clinic.doctor, style: GrannyTextStyles.body),
          ],
        ),
      ),
    );
  }
}

/// "Call Clinic" and "Directions" side by side, as the standard ones. The
/// labels wrap at large text sizes.
class ClinicGrannyActions extends StatelessWidget {
  const ClinicGrannyActions({super.key, required this.clinic});

  final ClinicDetails clinic;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: GrannySizes.gapSmall,
      children: [
        Expanded(
          child: GrannyButton(
            label: 'Call Clinic',
            semanticLabel: 'Call the clinic, ${clinic.phone}',
            icon: const Icon(Icons.phone_outlined),
            onTap: () => openLink(context, phoneUri(clinic.phone)),
          ),
        ),
        Expanded(
          child: GrannyButton(
            label: 'Directions',
            icon: const Icon(Icons.location_on_outlined),
            variant: GrannyButtonVariant.soft,
            onTap: () => openLink(context, mapsUri(clinic.address)),
          ),
        ),
      ],
    );
  }
}

/// Address, phone and email with icons, in the standard white card.
class ClinicGrannyContacts extends StatelessWidget {
  const ClinicGrannyContacts({super.key, required this.clinic});

  final ClinicDetails clinic;

  @override
  Widget build(BuildContext context) {
    return ContentCard(
      padding: const EdgeInsets.all(GrannySizes.gap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: GrannySizes.gap,
        children: [
          GrannyLabeledValue(
            icon: Icons.location_on_outlined,
            label: 'Address',
            value: clinic.address,
          ),
          GrannyLabeledValue(
            icon: Icons.phone_outlined,
            label: 'Phone',
            value: clinic.phone,
          ),
          GrannyLabeledValue(
            icon: Icons.mail_outline,
            label: 'Email',
            value: clinic.email,
          ),
        ],
      ),
    );
  }
}

/// Opening hours in two columns, as the standard list; the time goes under
/// the day when the text is too large for one line, never cut off.
class ClinicGrannyOpeningHours extends StatelessWidget {
  const ClinicGrannyOpeningHours({super.key, required this.hours});

  final List<OpeningHours> hours;

  @override
  Widget build(BuildContext context) {
    return ContentCard(
      padding: const EdgeInsets.all(GrannySizes.gap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: GrannySizes.gapSmall + 4,
        children: [
          for (final row in hours)
            MergeSemantics(
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: GrannySizes.gap,
                children: [
                  Text(row.days, style: GrannyTextStyles.body),
                  Text(row.time, style: GrannyTextStyles.label),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Where the information comes from and a reminder to check it.
class ClinicGrannySource extends StatelessWidget {
  const ClinicGrannySource({super.key, required this.clinic});

  final ClinicDetails clinic;

  @override
  Widget build(BuildContext context) {
    return ContentCard(
      padding: const EdgeInsets.all(GrannySizes.gap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: GrannySizes.gapSmall + 4,
        children: [
          // Not a link yet (no URL in the data): brand color as the standard
          // card, but no underline, so it does not look tappable.
          Text(
            clinic.sourceLabel,
            style: GrannyTextStyles.label.copyWith(color: GrannyColors.action),
          ),
          Text(clinic.sourceHint, style: GrannyTextStyles.body.copyWith(color: GrannyColors.text)),
        ],
      ),
    );
  }
}
