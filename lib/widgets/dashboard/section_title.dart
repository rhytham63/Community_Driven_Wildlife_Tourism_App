import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.title});

  final String title;

  static const Color ink = Color(0xFF213D2D);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: GoogleFonts.aleo(
          fontSize: 19,
          fontWeight: FontWeight.bold,
          color: ink,
          height: 1.2,
        ),
      ),
    );
  }
}
