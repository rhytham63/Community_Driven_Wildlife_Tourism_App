import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/dashboard_data.dart';
import '../../models/dashboard_models.dart';
import '../../widgets/dashboard/dashboard_page_header.dart';
import '../../widgets/dashboard/recent_sightings_list.dart';
import '../../widgets/dashboard/section_title.dart';

class LocalCommunityPage extends StatelessWidget {
  const LocalCommunityPage({super.key, required this.onSightingTap});

  final ValueChanged<LocalSighting> onSightingTap;

  static const Color cream = Color(0xFFF6F1E7);
  static const Color white = Color(0xFFFFFEFA);
  static const Color green = Color(0xFF204F36);
  static const Color border = Color(0xFFD5DFD0);
  static const Color muted = Color(0xFF657467);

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
                        const SectionTitle(title: 'Latest reports'),
                        RecentSightingsList(
                          sightings: kRecentSightings,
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
