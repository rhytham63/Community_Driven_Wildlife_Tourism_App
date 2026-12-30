import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/dashboard_data.dart';
import '../../models/dashboard_models.dart';
import '../../widgets/dashboard/dashboard_page_header.dart';
import '../../widgets/dashboard/recent_sightings_list.dart';
import '../../widgets/dashboard/section_title.dart';

class LocalCommunityPage extends StatelessWidget {
  const LocalCommunityPage({
    super.key,
    required this.onSightingTap,
    required this.searchController,
    required this.query,
    required this.onQueryChanged,
    required this.onClearSearch,
  });

  final ValueChanged<LocalSighting> onSightingTap;
  final TextEditingController searchController;
  final String query;
  final ValueChanged<String> onQueryChanged;
  final VoidCallback onClearSearch;

  static const Color cream = Color(0xFFF6F1E7);
  static const Color white = Color(0xFFFFFEFA);
  static const Color green = Color(0xFF204F36);
  static const Color border = Color(0xFFD5DFD0);
  static const Color ink = Color(0xFF213D2D);
  static const Color muted = Color(0xFF657467);

  @override
  Widget build(BuildContext context) {
    final normalizedQuery = query.trim().toLowerCase();
    final sightings = normalizedQuery.isEmpty
        ? kRecentSightings
        : kRecentSightings
            .where(
              (sighting) => '${sighting.title} ${sighting.subtitle} '
                      '${sighting.location}'
                  .toLowerCase()
                  .contains(normalizedQuery),
            )
            .toList();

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
                  const DashboardPageHeader(
                    icon: Icons.people_alt_rounded,
                    title: 'Local Community',
                    subtitle: 'Stories and updates from local guides',
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: border),
                          ),
                          child: TextField(
                            key: const ValueKey('community_search_field'),
                            controller: searchController,
                            onChanged: onQueryChanged,
                            textInputAction: TextInputAction.search,
                            style: GoogleFonts.karla(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: ink,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Search reports or guides',
                              hintStyle: GoogleFonts.karla(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: muted,
                              ),
                              prefixIcon: const Icon(
                                Icons.search_rounded,
                                size: 20,
                                color: muted,
                              ),
                              suffixIcon: query.isEmpty
                                  ? null
                                  : IconButton(
                                      tooltip: 'Clear search',
                                      onPressed: onClearSearch,
                                      icon: const Icon(
                                        Icons.close_rounded,
                                        size: 18,
                                        color: muted,
                                      ),
                                    ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 14,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        const SectionTitle(title: 'Latest reports'),
                        if (sightings.isEmpty)
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: white,
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(color: border),
                            ),
                            child: Column(
                              children: [
                                const Icon(
                                  Icons.search_off_rounded,
                                  size: 34,
                                  color: muted,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  'No reports match your search.',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.karla(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: ink,
                                    height: 1.35,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Try a different species or guide name.',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.karla(
                                    fontSize: 12.5,
                                    color: muted,
                                    height: 1.35,
                                  ),
                                ),
                              ],
                            ),
                          )
                        else
                          RecentSightingsList(
                            sightings: sightings,
                            onSightingTap: onSightingTap,
                          ),
                        const SizedBox(height: 22),
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: white,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: border),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.forum_rounded,
                                size: 20,
                                color: green,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'Guide stories and community follow-ups are coming soon. Follow local naturalists for fresh trail updates.',
                                  style: GoogleFonts.karla(
                                    fontSize: 13,
                                    color: muted,
                                    height: 1.35,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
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
