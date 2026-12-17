import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/theme.dart';
import '../../../onboarding/presentation/widgets/onboarding_reminder.dart';
import '../../data/home_mock_data.dart';
import '../widgets/ai_assistant_widget.dart';
import '../widgets/medications_widget.dart';
import '../widgets/mood_widget.dart';
import '../widgets/weather_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
            SizedBox(
              height: 51,
              child: Row(
                children: [
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        style: AppTextStyles.logo,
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
                  // Shown while setup steps are skipped or postponed.
                  const OnboardingReminder(),
                ],
              ),
            ),
            const AiAssistantWidget(),
            const SizedBox(height: AppSpacing.m),
            const MedicationsWidget(data: HomeMockData.medications),
            const SizedBox(height: AppSpacing.m),
            const MoodWidget(),
            const SizedBox(height: AppSpacing.m),
            const WeatherWidget(data: HomeMockData.weather),
          ],
        ),
      ),
    );
  }
}
