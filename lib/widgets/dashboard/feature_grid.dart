import 'package:material_ui/material_ui.dart';

import '../../models/dashboard_models.dart';
import 'feature_card.dart';

class FeatureGrid extends StatelessWidget {
  const FeatureGrid({
    super.key,
    required this.features,
    required this.onFeatureTap,
  });

  final List<DashboardFeature> features;
  final ValueChanged<DashboardFeature> onFeatureTap;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: features.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        mainAxisExtent: 172,
      ),
      itemBuilder: (context, index) {
        final feature = features[index];
        return FeatureCard(
          key: ValueKey('feature_${feature.id}'),
          feature: feature,
          onTap: () => onFeatureTap(feature),
        );
      },
    );
  }
}
