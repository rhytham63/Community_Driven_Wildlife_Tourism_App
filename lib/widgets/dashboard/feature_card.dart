import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../models/dashboard_models.dart';

class FeatureCard extends StatelessWidget {
  const FeatureCard({super.key, required this.feature, required this.onTap});

  final DashboardFeature feature;
  final VoidCallback onTap;

  static const Color white = Color(0xFFFFFEFA);
  static const Color border = Color(0xFFD5DFD0);
  static const Color ink = Color(0xFF213D2D);
  static const Color muted = Color(0xFF657467);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: const BorderSide(color: border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: feature.tint,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(feature.icon, size: 22, color: feature.accent),
              ),
              const SizedBox(height: 10),
              Text(
                feature.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.karla(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: ink,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                feature.subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.karla(
                  fontSize: 12.5,
                  color: muted,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
