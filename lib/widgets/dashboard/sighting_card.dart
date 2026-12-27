import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../models/dashboard_models.dart';
import 'dashboard_badge.dart';

class SightingCard extends StatelessWidget {
  const SightingCard({super.key, required this.sighting});

  final LocalSighting sighting;

  static const Color white = Color(0xFFFFFEFA);
  static const Color green = Color(0xFF204F36);
  static const Color greenTint = Color(0xFFE4EDE2);
  static const Color amberTint = Color(0xFFF6E8D8);
  static const Color amberDeep = Color(0xFF8A4E15);
  static const Color border = Color(0xFFD5DFD0);
  static const Color ink = Color(0xFF213D2D);
  static const Color muted = Color(0xFF657467);

  @override
  Widget build(BuildContext context) {
    final badgeLabel = sighting.badgeLabel;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: border),
        boxShadow: [
          BoxShadow(
            color: ink.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: sighting.tint,
              borderRadius: BorderRadius.circular(16),
            ),
            child: _SightingThumb(sighting: sighting),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sighting.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.karla(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: ink,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  sighting.subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.karla(
                    fontSize: 12.5,
                    color: muted,
                    height: 1.3,
                  ),
                ),
                if (badgeLabel != null) ...[
                  const SizedBox(height: 8),
                  DashboardBadge(
                    label: badgeLabel,
                    icon: sighting.isVerified
                        ? Icons.verified_user_rounded
                        : null,
                    backgroundColor:
                        sighting.isVerified ? greenTint : amberTint,
                    foregroundColor: sighting.isVerified ? green : amberDeep,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SightingThumb extends StatelessWidget {
  const _SightingThumb({required this.sighting});

  final LocalSighting sighting;

  @override
  Widget build(BuildContext context) {
    final assetPath = sighting.assetPath;
    if (assetPath == null) {
      return Icon(sighting.icon, size: 26, color: sighting.accent);
    }
    return Image.asset(
      assetPath,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) =>
          Icon(sighting.icon, size: 26, color: sighting.accent),
    );
  }
}
