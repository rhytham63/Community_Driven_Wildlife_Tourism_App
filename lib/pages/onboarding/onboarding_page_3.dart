import 'package:material_ui/material_ui.dart';

import 'onboarding_page_layout.dart';

class OnboardingPage3 extends StatelessWidget {
  const OnboardingPage3({super.key});

  @override
  Widget build(BuildContext context) {
    return const OnboardingPageLayout(
      step: 3,
      eyebrow: 'PLAN',
      icon: Icons.map_rounded,
      detailIcon: Icons.route_rounded,
      title: 'Plan Your Journey',
      description:
          'Create personalized itineraries, book guided tours, and track '
          'your wildlife sightings all in one place.',
      accent: Color(0xFF2F6690),
      tint: Color(0xFFE1ECF3),
    );
  }
}
