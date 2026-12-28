import 'package:material_ui/material_ui.dart';

import '../../data/routes_data.dart';
import '../../widgets/dashboard/dashboard_page_header.dart';
import '../../widgets/dashboard/eco_route_card.dart';

class EcoRoutesPage extends StatelessWidget {
  const EcoRoutesPage({super.key});

  static const Color cream = Color(0xFFF6F1E7);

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
                    icon: Icons.route_rounded,
                    title: 'Eco Routes',
                    subtitle: 'Low-impact trails across Bardiya',
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var i = 0; i < kEcoRoutes.length; i++)
                          Padding(
                            padding: EdgeInsets.only(
                              bottom: i == kEcoRoutes.length - 1 ? 0 : 16,
                            ),
                            child: EcoRouteCard(route: kEcoRoutes[i]),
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
