import '../models/dashboard_models.dart';
import 'dashboard_data.dart';

const List<EcoRoute> kEcoRoutes = [
  kSuggestedEcoRoute,
  EcoRoute(
    title: 'Khata Corridor Trail',
    badgeLabel: 'Moderate',
    distance: '6.8 km',
    duration: '2h 30m',
    difficulty: 'Moderate',
    notice: 'Follows existing forest tracks near Khata',
  ),
  EcoRoute(
    title: 'Karnali Riverbank Stroll',
    badgeLabel: 'Low Impact',
    distance: '2.6 km',
    duration: '55m',
    difficulty: 'Easy',
    notice: 'Stays clear of 2 sandbank nesting sites',
  ),
];
