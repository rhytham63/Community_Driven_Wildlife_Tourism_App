import 'package:material_ui/material_ui.dart';

import 'onboarding_page_layout.dart';

class OnboardingPage1 extends StatelessWidget {
  const OnboardingPage1({super.key});

  @override
  Widget build(BuildContext context) {
    return const OnboardingPageLayout(
      step: 1,
      eyebrow: 'DISCOVER',
      icon: Icons.explore_rounded,
      detailIcon: Icons.eco_rounded,
      title: 'Explore Wildlife',
      description: 'Discover amazing wildlife destinations around the world. '
          'From African safaris to tropical rainforests.',
      accent: Color(0xFF204F36),
      tint: Color(0xFFE4EDE2),
    );
  }
}
