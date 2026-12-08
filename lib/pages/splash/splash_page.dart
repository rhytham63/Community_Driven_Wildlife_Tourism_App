import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  static const Color cream = Color(0xFFF6F1E7);
  static const Color green = Color(0xFF204F36);
  static const Color muted = Color(0xFF657467);
  static const Color white = Colors.white;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pushReplacementNamed('/onboarding');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: green,
                  borderRadius: BorderRadius.circular(32),
                ),
                child: const Icon(Icons.nature_people, size: 64, color: white),
              ),
              const SizedBox(height: 24),
              Text(
                'Wildlife Tourism',
                style: GoogleFonts.aleo(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: green,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Discover Nature\'s Wonders',
                style: GoogleFonts.karla(
                  fontSize: 16,
                  color: muted,
                ),
              ),
              const SizedBox(height: 48),
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation(green),
              ),
            ],
          ),
        ),
      ),
    );
  }
}