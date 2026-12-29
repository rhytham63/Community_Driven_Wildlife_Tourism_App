import 'package:material_ui/material_ui.dart';

class SightingPrediction {
  const SightingPrediction({
    required this.species,
    required this.probability,
    required this.icon,
    required this.accent,
    required this.tint,
    this.assetPath,
    this.bestTime,
    this.zone,
  });

  final String species;
  final int probability;
  final IconData icon;
  final Color accent;
  final Color tint;
  final String? assetPath;
  final String? bestTime;
  final String? zone;
}

class DashboardFeature {
  const DashboardFeature({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accent,
    required this.tint,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;
  final Color tint;
}

class EcoRoute {
  const EcoRoute({
    required this.title,
    required this.badgeLabel,
    required this.distance,
    required this.duration,
    required this.difficulty,
    required this.notice,
  });

  final String title;
  final String badgeLabel;
  final String distance;
  final String duration;
  final String difficulty;
  final String notice;
}

class LocalSighting {
  const LocalSighting({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.location,
    required this.icon,
    required this.accent,
    required this.tint,
    this.assetPath,
    this.badgeLabel,
    this.isVerified = false,
  });

  final String title;
  final String subtitle;
  final String description;
  final String location;
  final IconData icon;
  final Color accent;
  final Color tint;
  final String? assetPath;
  final String? badgeLabel;
  final bool isVerified;
}
