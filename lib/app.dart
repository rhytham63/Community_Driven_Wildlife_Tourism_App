import 'package:material_ui/material_ui.dart';

import 'pages/splash/splash_page.dart';
import 'pages/onboarding/onboarding_screen.dart';
import 'pages/auth/login_page.dart';
import 'pages/auth/sign_up_page.dart';
import 'pages/dashboard/dashboard_page.dart';

class WildlifeTourismApp extends StatelessWidget {
  const WildlifeTourismApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wildlife Tourism',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF204F36)),
        scaffoldBackgroundColor: const Color(0xFFF6F1E7),
      ),
      home: const DashboardPage(),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashPage(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignUpPage(),
        '/dashboard': (context) => const DashboardPage(),
      },
    );
  }
}