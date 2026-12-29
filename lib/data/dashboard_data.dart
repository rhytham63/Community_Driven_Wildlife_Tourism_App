import 'package:material_ui/material_ui.dart';

import '../models/dashboard_models.dart';

const String kDashboardGreeting = 'Good morning,';
const String kDashboardExplorerName = 'Explorer';
const String kDashboardLocation = 'Bardiya National Park';

const String kPredictorTitle = 'Smart Sighting Predictor';
const String kPredictorBadgeLabel = 'Today';

const String kFeaturesSectionTitle = 'Explore features';
const String kEcoRouteSectionTitle = 'Suggested eco-route';
const String kSightingsSectionTitle = 'Recent local sightings';

const SightingPrediction kFeaturedPrediction = SightingPrediction(
  species: 'Greater One-horned Rhino',
  probability: 82,
  icon: Icons.pets_rounded,
  accent: Color(0xFF204F36),
  tint: Color(0xFFE4EDE2),
  assetPath: 'lib/assets/icons/rhino_mascot.png',
  bestTime: '6:00 – 8:00 AM',
  zone: 'Laal Mati floodplain',
);

const List<SightingPrediction> kOtherPredictions = [
  SightingPrediction(
    species: 'Tiger',
    probability: 34,
    icon: Icons.pets_rounded,
    accent: Color(0xFFC8732B),
    tint: Color(0xFFF6E8D8),
  ),
  SightingPrediction(
    species: 'Gharial',
    probability: 24,
    icon: Icons.waves_rounded,
    accent: Color(0xFF2F6690),
    tint: Color(0xFFE1ECF3),
  ),
  SightingPrediction(
    species: 'Leopard',
    probability: 36,
    icon: Icons.cruelty_free_rounded,
    accent: Color(0xFF657467),
    tint: Color(0xFFE9EFE5),
  ),
];

const List<DashboardFeature> kDashboardFeatures = [
  DashboardFeature(
    id: 'ai_photo_id',
    title: 'AI Photo ID',
    subtitle: 'Snap a photo to identify wildlife',
    icon: Icons.center_focus_strong_rounded,
    accent: Color(0xFF204F36),
    tint: Color(0xFFE4EDE2),
  ),
  DashboardFeature(
    id: 'local_knowledge',
    title: 'Local Knowledge',
    subtitle: 'Stories and tips from local guides',
    icon: Icons.record_voice_over_rounded,
    accent: Color(0xFFC8732B),
    tint: Color(0xFFF6E8D8),
  ),
  DashboardFeature(
    id: 'eco_routing',
    title: 'Eco-Routing',
    subtitle: 'Low-impact trails and routes',
    icon: Icons.alt_route_rounded,
    accent: Color(0xFF2F6690),
    tint: Color(0xFFE1ECF3),
  ),
  DashboardFeature(
    id: 'sighting_predictor',
    title: 'Sighting Predictor',
    subtitle: 'Where to look right now',
    icon: Icons.online_prediction_rounded,
    accent: Color(0xFF204F36),
    tint: Color(0xFFE4EDE2),
  ),
];

const EcoRoute kSuggestedEcoRoute = EcoRoute(
  title: 'Riverside Walk Loop',
  badgeLabel: 'Low Impact',
  distance: '4.2 km',
  duration: '1h 40m',
  difficulty: 'Easy',
  notice: 'Avoids 3 sensitive nesting zones',
);

const List<LocalSighting> kRecentSightings = [
  LocalSighting(
    title: 'Rhino near Laal Mati',
    subtitle: 'Shared by Guide Ram · 25 mins ago',
    description:
        'A greater one-horned rhino was grazing calmly along the Laal Mati floodplain, with clear tracks leading toward the riverbank.',
    location: 'Laal Mati floodplain, Bardiya',
    icon: Icons.pets_rounded,
    accent: Color(0xFF204F36),
    tint: Color(0xFFE4EDE2),
    assetPath: 'lib/assets/icons/rhino_mascot.png',
    badgeLabel: 'Verified',
    isVerified: true,
  ),
  LocalSighting(
    title: 'Tiger tracks near Khata Corridor',
    subtitle: 'Shared by Guide Sita · 1 hr ago',
    description:
        'Fresh pugmarks were spotted along the forest track near the Khata Corridor buffer zone. Guides advise keeping a safe distance.',
    location: 'Khata Corridor, Bardiya',
    icon: Icons.pets_rounded,
    accent: Color(0xFFC8732B),
    tint: Color(0xFFF6E8D8),
    badgeLabel: 'Verified',
    isVerified: true,
  ),
  LocalSighting(
    title: 'Gharial basking on the Karnali bank',
    subtitle: 'Shared by Naturalist Dev · 2 hrs ago',
    description:
        'A gharial was seen basking on a quiet sandbank of the Karnali river. Please keep noise low and stay on the marked trail.',
    location: 'Karnali riverbank, Bardiya',
    icon: Icons.waves_rounded,
    accent: Color(0xFF2F6690),
    tint: Color(0xFFE1ECF3),
    badgeLabel: 'New report',
  ),
];
