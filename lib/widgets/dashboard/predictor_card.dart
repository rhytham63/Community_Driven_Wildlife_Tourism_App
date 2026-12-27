import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../models/dashboard_models.dart';
import 'dashboard_badge.dart';

class PredictorCard extends StatelessWidget {
  const PredictorCard({
    super.key,
    required this.title,
    required this.badgeLabel,
    required this.featured,
    required this.others,
  });

  final String title;
  final String badgeLabel;
  final SightingPrediction featured;
  final List<SightingPrediction> others;

  static const Color white = Color(0xFFFFFEFA);
  static const Color green = Color(0xFF204F36);
  static const Color greenTint = Color(0xFFE4EDE2);
  static const Color border = Color(0xFFD5DFD0);
  static const Color ink = Color(0xFF213D2D);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: border),
        boxShadow: [
          BoxShadow(
            color: ink.withValues(alpha: 0.08),
            blurRadius: 26,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: greenTint,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.auto_awesome_rounded,
                  size: 18,
                  color: green,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.aleo(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: ink,
                    height: 1.25,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              DashboardBadge(
                label: badgeLabel,
                backgroundColor: greenTint,
                foregroundColor: green,
              ),
            ],
          ),
          const SizedBox(height: 16),
          _FeaturedPrediction(prediction: featured),
          const SizedBox(height: 16),
          for (var i = 0; i < others.length; i++)
            Padding(
              padding: EdgeInsets.only(
                bottom: i == others.length - 1 ? 0 : 12,
              ),
              child: _PredictionBarRow(prediction: others[i]),
            ),
        ],
      ),
    );
  }
}

class _FeaturedPrediction extends StatelessWidget {
  const _FeaturedPrediction({required this.prediction});

  final SightingPrediction prediction;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: prediction.tint,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: prediction.accent.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: PredictorCard.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: _PredictionThumb(prediction: prediction),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  prediction.species,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.karla(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: PredictorCard.ink,
                    height: 1.25,
                  ),
                ),
                if (prediction.bestTime != null) ...[
                  const SizedBox(height: 6),
                  _MetaLine(
                    icon: Icons.schedule_rounded,
                    text: 'Best time · ${prediction.bestTime}',
                    color: prediction.accent,
                  ),
                ],
                if (prediction.zone != null) ...[
                  const SizedBox(height: 4),
                  _MetaLine(
                    icon: Icons.location_on_rounded,
                    text: 'Zone · ${prediction.zone}',
                    color: prediction.accent,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${prediction.probability}%',
            style: GoogleFonts.aleo(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: prediction.accent,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaLine extends StatelessWidget {
  const _MetaLine({
    required this.icon,
    required this.text,
    required this.color,
  });

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 1.5),
          child: Icon(icon, size: 13, color: color),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.karla(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
              height: 1.3,
            ),
          ),
        ),
      ],
    );
  }
}

class _PredictionThumb extends StatelessWidget {
  const _PredictionThumb({required this.prediction});

  final SightingPrediction prediction;

  @override
  Widget build(BuildContext context) {
    final assetPath = prediction.assetPath;
    if (assetPath == null) {
      return Icon(prediction.icon, size: 26, color: prediction.accent);
    }
    return Image.asset(
      assetPath,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) =>
          Icon(prediction.icon, size: 26, color: prediction.accent),
    );
  }
}

class _PredictionBarRow extends StatelessWidget {
  const _PredictionBarRow({required this.prediction});

  final SightingPrediction prediction;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(prediction.icon, size: 16, color: prediction.accent),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                prediction.species,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.karla(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: PredictorCard.ink,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '${prediction.probability}%',
              style: GoogleFonts.karla(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: PredictorCard.ink,
              ),
            ),
          ],
        ),
        const SizedBox(height: 7),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: prediction.probability / 100,
            minHeight: 7,
            backgroundColor: prediction.tint,
            valueColor: AlwaysStoppedAnimation<Color>(prediction.accent),
          ),
        ),
      ],
    );
  }
}
