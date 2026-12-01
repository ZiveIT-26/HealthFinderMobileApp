import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/design_scale.dart';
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
      // Figma "Home · 90%": the layout follows the app scale, the text keeps
      // its real size. Scrolls when it doesn't fit.
      child: UnscaledText(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.m,
            0,
            AppSpacing.m,
            AppSpacing.m,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // The logo keeps the screen side padding (18), the cards 12.
              Container(
                height: 48,
                padding: const EdgeInsets.only(
                  left: AppSpacing.screen - AppSpacing.m,
                ),
                alignment: Alignment.centerLeft,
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
              const Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: _gap,
                children: [
                  AiAssistantWidget(),
                  MedicationsWidget(data: HomeMockData.medications),
                  MoodWidget(),
                  WeatherWidget(data: HomeMockData.weather),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Between the cards (Figma: 9 at 90%).
  static const _gap = 10.0;
}
