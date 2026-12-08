import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingPage3 extends StatelessWidget {
  const OnboardingPage3({super.key});

  static const Color cream = Color(0xFFF6F1E7);
  static const Color green = Color(0xFF204F36);
  static const Color muted = Color(0xFF657467);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  color: green.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(140),
                ),
                child: const Icon(Icons.map, size: 120, color: green),
              ),
              const SizedBox(height: 40),
              Text(
                'Plan Your Journey',
                style: GoogleFonts.aleo(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: green,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'Create personalized itineraries, book guided tours, and track your wildlife sightings all in one place.',
                style: GoogleFonts.karla(
                  fontSize: 16,
                  color: muted,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}