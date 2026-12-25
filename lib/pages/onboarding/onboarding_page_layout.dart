import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPageLayout extends StatelessWidget {
  const OnboardingPageLayout({
    super.key,
    required this.step,
    required this.eyebrow,
    required this.icon,
    required this.detailIcon,
    required this.title,
    required this.description,
    required this.accent,
    required this.tint,
  });

  final int step;
  final String eyebrow;
  final IconData icon;
  final IconData detailIcon;
  final String title;
  final String description;
  final Color accent;
  final Color tint;

  static const Color green = Color(0xFF204F36);
  static const Color muted = Color(0xFF657467);
  static const Color white = Colors.white;

  Widget _dot(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  @override
  Widget build(BuildContext context) {
    final stepLabel = 'STEP ${step.toString().padLeft(2, '0')} · $eyebrow';
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Column(
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 300),
                child: AspectRatio(
                  aspectRatio: 300 / 246,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            color: tint,
                            borderRadius: BorderRadius.circular(38),
                            border: Border.all(
                              color: accent.withValues(alpha: 0.16),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 18,
                        right: 20,
                        child: _dot(54, accent.withValues(alpha: 0.10)),
                      ),
                      Positioned(
                        bottom: 22,
                        left: 20,
                        child: _dot(24, accent.withValues(alpha: 0.18)),
                      ),
                      Positioned(
                        top: 28,
                        left: 26,
                        child: _dot(10, accent.withValues(alpha: 0.35)),
                      ),
                      Container(
                        width: 136,
                        height: 136,
                        decoration: BoxDecoration(
                          color: white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: accent.withValues(alpha: 0.22),
                              blurRadius: 32,
                              offset: const Offset(0, 14),
                            ),
                          ],
                        ),
                        child: Icon(icon, size: 66, color: accent),
                      ),
                      Positioned(
                        bottom: 26,
                        right: 24,
                        child: Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: white,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: accent.withValues(alpha: 0.18),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Icon(detailIcon, size: 24, color: accent),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 26),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: tint,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: accent.withValues(alpha: 0.16)),
                ),
                child: Text(
                  stepLabel,
                  style: GoogleFonts.karla(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    color: accent,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                title,
                textAlign: TextAlign.center,
                style: GoogleFonts.aleo(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                  color: green,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                description,
                textAlign: TextAlign.center,
                style: GoogleFonts.karla(
                  fontSize: 15.5,
                  height: 1.55,
                  color: muted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
