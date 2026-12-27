import 'package:material_ui/material_ui.dart';

import '../../models/dashboard_models.dart';
import 'sighting_card.dart';

class RecentSightingsList extends StatelessWidget {
  const RecentSightingsList({super.key, required this.sightings});

  final List<LocalSighting> sightings;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < sightings.length; i++)
          Padding(
            padding: EdgeInsets.only(
              bottom: i == sightings.length - 1 ? 0 : 12,
            ),
            child: SightingCard(
              key: ValueKey('sighting_${sightings[i].title}'),
              sighting: sightings[i],
            ),
          ),
      ],
    );
  }
}
