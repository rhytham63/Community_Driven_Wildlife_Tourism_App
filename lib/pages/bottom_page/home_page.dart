import 'package:material_ui/material_ui.dart';

import '../../data/dashboard_data.dart';
import '../../models/dashboard_models.dart';
import '../../widgets/dashboard/dashboard_header.dart';
import '../../widgets/dashboard/eco_route_card.dart';
import '../../widgets/dashboard/feature_grid.dart';
import '../../widgets/dashboard/predictor_card.dart';
import '../../widgets/dashboard/recent_sightings_list.dart';
import '../../widgets/dashboard/section_title.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.onFeatureTap,
    required this.onSightingTap,
  });

  final ValueChanged<DashboardFeature> onFeatureTap;
  final ValueChanged<LocalSighting> onSightingTap;

  static const Color cream = Color(0xFFF6F1E7);
  static const double _headerOverlap = 56;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: cream,
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const DashboardHeader(
                    greeting: kDashboardGreeting,
                    name: kDashboardExplorerName,
                    location: kDashboardLocation,
                  ),
                  Transform.translate(
                    offset: const Offset(0, -_headerOverlap),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const PredictorCard(
                            title: kPredictorTitle,
                            badgeLabel: kPredictorBadgeLabel,
                            featured: kFeaturedPrediction,
                            others: kOtherPredictions,
                          ),
                          const SizedBox(height: 26),
                          const SectionTitle(title: kFeaturesSectionTitle),
                          FeatureGrid(
                            features: kDashboardFeatures,
                            onFeatureTap: onFeatureTap,
                          ),
                          const SizedBox(height: 26),
                          const SectionTitle(title: kEcoRouteSectionTitle),
                          const EcoRouteCard(route: kSuggestedEcoRoute),
                          const SizedBox(height: 26),
                          const SectionTitle(title: kSightingsSectionTitle),
                          RecentSightingsList(
                            sightings: kRecentSightings,
                            onSightingTap: onSightingTap,
                          ),
                          const SizedBox(height: 28),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
