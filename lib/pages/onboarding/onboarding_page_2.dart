import 'package:material_ui/material_ui.dart';

import 'onboarding_page_layout.dart';

class OnboardingPage2 extends StatelessWidget {
  const OnboardingPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return const OnboardingPageLayout(
      step: 2,
      eyebrow: 'CAPTURE',
      icon: Icons.photo_camera_rounded,
      detailIcon: Icons.auto_awesome_rounded,
      title: 'Capture Moments',
      description:
          'Take stunning photos of rare species and share your wildlife '
          'encounters with the community.',
      accent: Color(0xFFC8732B),
      tint: Color(0xFFF6E8D8),
    );
  }
}
