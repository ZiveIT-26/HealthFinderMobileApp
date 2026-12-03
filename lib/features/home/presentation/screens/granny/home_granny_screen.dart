import 'package:health_finder/core/theme/app_colors.dart';
import 'package:health_finder/core/theme/app_spacing.dart';
import 'package:health_finder/core/theme/granny_theme.dart';
import 'package:health_finder/features/home/data/home_mock_data.dart';
import 'package:health_finder/features/home/presentation/widgets/granny/ai_assistant_granny_widget.dart';
import 'package:health_finder/features/home/presentation/widgets/granny/medications_granny_widget.dart';
import 'package:health_finder/features/home/presentation/widgets/granny/mood_granny_widget.dart';
import 'package:health_finder/features/home/presentation/widgets/granny/weather_granny_widget.dart';
import 'package:material_ui/material_ui.dart';

class HomeGrannyScreen extends StatelessWidget {
  const HomeGrannyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      // 1:1 with Figma, like the other screens; scrolls when it doesn't fit.
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screen,
          0,
          AppSpacing.screen,
          AppSpacing.m,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Figma "App header" of the granny Home: 32 px logo, 12 px
            // above and below; grows with the system text size.
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.m),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text.rich(
                  TextSpan(
                    style: GrannyTextStyles.logo,
                    children: const [
                      TextSpan(text: 'Health'),
                      TextSpan(
                        text: 'Finder',
                        style: TextStyle(color: AppColors.colorBrand),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Column(
              spacing: AppSpacing.m,
              children: [
                const AiAssistantGrannyWidget(),
                const MedicationsGrannyWidget(data: HomeMockData.medications),
                const MoodGrannyWidget(),
                const WeatherGrannyWidget(data: HomeMockData.weather),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
