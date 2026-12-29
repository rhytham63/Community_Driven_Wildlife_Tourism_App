import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/routes_data.dart';
import '../../widgets/dashboard/dashboard_page_header.dart';
import '../../widgets/dashboard/eco_route_card.dart';

class EcoRoutesPage extends StatelessWidget {
  const EcoRoutesPage({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  final String selectedFilter;
  final ValueChanged<String> onFilterChanged;

  static const Color cream = Color(0xFFF6F1E7);
  static const List<String> _filters = ['All', 'Easy', 'Moderate'];

  @override
  Widget build(BuildContext context) {
    final routes = selectedFilter == 'All'
        ? kEcoRoutes
        : kEcoRoutes
            .where((route) => route.difficulty == selectedFilter)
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
                    icon: Icons.route_rounded,
                    title: 'Eco Routes',
                    subtitle: 'Low-impact trails across Bardiya',
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final filter in _filters)
                              _RouteFilterChip(
                                label: filter,
                                selected: filter == selectedFilter,
                                onTap: () => onFilterChanged(filter),
                              ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        if (routes.isEmpty)
                          const _RoutesEmptyState()
                        else
                          for (var i = 0; i < routes.length; i++)
                            Padding(
                              padding: EdgeInsets.only(
                                bottom: i == routes.length - 1 ? 0 : 16,
                              ),
                              child: EcoRouteCard(route: routes[i]),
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

class _RouteFilterChip extends StatelessWidget {
  const _RouteFilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  static const Color white = Color(0xFFFFFEFA);
  static const Color green = Color(0xFF204F36);
  static const Color border = Color(0xFFD5DFD0);
  static const Color ink = Color(0xFF213D2D);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? green : white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
          side: BorderSide(color: selected ? green : border),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: ValueKey('route_filter_$label'),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
            child: Text(
              label,
              style: GoogleFonts.karla(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: selected ? white : ink,
                height: 1.1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RoutesEmptyState extends StatelessWidget {
  const _RoutesEmptyState();

  static const Color white = Color(0xFFFFFEFA);
  static const Color border = Color(0xFFD5DFD0);
  static const Color muted = Color(0xFF657467);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: border),
      ),
      child: Column(
        children: [
          const Icon(Icons.route_rounded, size: 34, color: muted),
          const SizedBox(height: 10),
          Text(
            'No routes match this difficulty yet.',
            textAlign: TextAlign.center,
            style: GoogleFonts.karla(
              fontSize: 13.5,
              color: muted,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}
