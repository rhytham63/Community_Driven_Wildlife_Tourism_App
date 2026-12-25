import 'dart:async';

import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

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
  static const Color amber = Color(0xFFC8732B);

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pushReplacementNamed('/onboarding');
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Widget _circle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  Widget _featurePill(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: white.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: green.withValues(alpha: 0.10)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: green,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 7),
          Text(
            label,
            style: GoogleFonts.karla(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: green,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: Stack(
        children: [
          Positioned(
            top: -90,
            right: -70,
            child: _circle(240, green.withValues(alpha: 0.08)),
          ),
          Positioned(
            bottom: -110,
            left: -80,
            child: _circle(280, green.withValues(alpha: 0.06)),
          ),
          Positioned(
            bottom: 170,
            right: 34,
            child: _circle(16, amber.withValues(alpha: 0.30)),
          ),
          Positioned(
            top: 140,
            left: 34,
            child: _circle(10, amber.withValues(alpha: 0.35)),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  const Spacer(flex: 3),
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: 1),
                    duration: const Duration(milliseconds: 850),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.scale(
                          scale: 0.94 + 0.06 * value,
                          child: child,
                        ),
                      );
                    },
                    child: Column(
                      children: [
                        Container(
                          width: 164,
                          height: 164,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: white,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: green.withValues(alpha: 0.12),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: green.withValues(alpha: 0.16),
                                blurRadius: 36,
                                offset: const Offset(0, 18),
                              ),
                            ],
                          ),
                          child: Image.asset(
                            'lib/assets/icons/rhino_mascot.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(height: 32),
                        Text(
                          'Wildlife Tourism',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.aleo(
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                            letterSpacing: -0.5,
                            color: green,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Discover Nature's Wonders",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.karla(
                            fontSize: 16,
                            color: muted,
                            letterSpacing: 0.2,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _featurePill('Explore'),
                            _featurePill('Capture'),
                            _featurePill('Plan'),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Spacer(flex: 4),
                  SizedBox(
                    width: 26,
                    height: 26,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.6,
                      valueColor: const AlwaysStoppedAnimation(green),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Preparing your adventure…',
                    style: GoogleFonts.karla(fontSize: 13, color: muted),
                  ),
                  const SizedBox(height: 28),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
