import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../models/dashboard_models.dart';
import 'dashboard_badge.dart';

class EcoRouteCard extends StatelessWidget {
  const EcoRouteCard({super.key, required this.route});

  final EcoRoute route;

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
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: border),
        boxShadow: [
          BoxShadow(
            color: ink.withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  route.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.aleo(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: ink,
                    height: 1.25,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              DashboardBadge(
                label: route.badgeLabel,
                icon: Icons.eco_rounded,
                backgroundColor: greenTint,
                foregroundColor: green,
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: const SizedBox(
              height: 140,
              child: CustomPaint(
                painter: _EcoRouteMapPainter(),
                child: SizedBox.expand(),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _RouteStat(
                  icon: Icons.route_rounded,
                  label: 'Distance',
                  value: route.distance,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _RouteStat(
                  icon: Icons.schedule_rounded,
                  label: 'Duration',
                  value: route.duration,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _RouteStat(
                  icon: Icons.landscape_rounded,
                  label: 'Difficulty',
                  value: route.difficulty,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: amberTint,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                const Icon(Icons.eco_rounded, size: 16, color: amberDeep),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    route.notice,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.karla(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: amberDeep,
                      height: 1.3,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RouteStat extends StatelessWidget {
  const _RouteStat({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15, color: EcoRouteCard.muted),
              const SizedBox(width: 4),
              Text(
                label,
                style: GoogleFonts.karla(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: EcoRouteCard.muted,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            value,
            style: GoogleFonts.karla(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: EcoRouteCard.ink,
              height: 1.2,
            ),
          ),
        ),
      ],
    );
  }
}

class _EcoRouteMapPainter extends CustomPainter {
  const _EcoRouteMapPainter();

  static const Color mapBase = Color(0xFFE9F0E3);
  static const Color mapPatch = Color(0xFFDCE7D5);
  static const Color mapPatchLight = Color(0xFFF1F4EA);
  static const Color river = Color(0xFFC9DDE9);
  static const Color routeCasing = Color(0xFFFFFFFF);
  static const Color startDot = Color(0xFF204F36);
  static const Color endDot = Color(0xFFC8732B);
  static const Color tree = Color(0xFF9DBB9A);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    canvas.drawRect(Offset.zero & size, Paint()..color = mapBase);

    canvas.drawCircle(
      Offset(w * 0.16, h * 0.24),
      h * 0.46,
      Paint()..color = mapPatch,
    );
    canvas.drawCircle(
      Offset(w * 0.9, h * 0.08),
      h * 0.34,
      Paint()..color = mapPatch,
    );
    canvas.drawCircle(
      Offset(w * 0.4, h * 1.05),
      h * 0.52,
      Paint()..color = mapPatchLight,
    );

    final riverPath = Path()
      ..moveTo(w * 0.66, -h * 0.15)
      ..cubicTo(w * 0.5, h * 0.28, w * 0.82, h * 0.58, w * 0.6, h * 1.15);
    canvas.drawPath(
      riverPath,
      Paint()
        ..color = river
        ..style = PaintingStyle.stroke
        ..strokeWidth = h * 0.2
        ..strokeCap = StrokeCap.round,
    );

    final treePaint = Paint()..color = tree;
    canvas.drawCircle(Offset(w * 0.3, h * 0.26), 3.2, treePaint);
    canvas.drawCircle(Offset(w * 0.38, h * 0.66), 2.6, treePaint);
    canvas.drawCircle(Offset(w * 0.86, h * 0.74), 3.2, treePaint);
    canvas.drawCircle(Offset(w * 0.78, h * 0.86), 2.4, treePaint);

    final routePath = Path()
      ..moveTo(w * 0.14, h * 0.74)
      ..cubicTo(w * 0.3, h * 0.3, w * 0.5, h * 0.82, w * 0.74, h * 0.34);
    canvas.drawPath(
      routePath,
      Paint()
        ..color = routeCasing
        ..style = PaintingStyle.stroke
        ..strokeWidth = 8
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawPath(
      routePath,
      Paint()
        ..color = EcoRouteCard.green
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round,
    );

    const start = Offset(0.14, 0.74);
    const end = Offset(0.74, 0.34);
    final startPoint = Offset(w * start.dx, h * start.dy);
    final endPoint = Offset(w * end.dx, h * end.dy);
    canvas.drawCircle(startPoint, 7, Paint()..color = routeCasing);
    canvas.drawCircle(startPoint, 4.5, Paint()..color = startDot);
    canvas.drawCircle(endPoint, 8, Paint()..color = routeCasing);
    canvas.drawCircle(endPoint, 5.5, Paint()..color = endDot);
  }

  @override
  bool shouldRepaint(covariant _EcoRouteMapPainter oldDelegate) => false;
}
