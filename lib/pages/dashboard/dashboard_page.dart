import 'package:material_ui/material_ui.dart';

import '../../models/dashboard_models.dart';
import '../../widgets/dashboard/dashboard_bottom_nav.dart';
import '../../widgets/dashboard/sighting_card.dart';
import '../bottom_page/home_page.dart';
import '../bottom_page/local_page.dart';
import '../bottom_page/profile_page.dart';
import '../bottom_page/routes_page.dart';
import '../bottom_page/scan_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedTabIndex = 0;
  String _routeDifficultyFilter = 'All';

  static const Color cream = Color(0xFFF6F1E7);
  static const Color green = Color(0xFF204F36);

  void _handleTabSelected(int index) {
    if (index == _selectedTabIndex) return;
    setState(() => _selectedTabIndex = index);
  }

  void _handleRouteFilterChanged(String filter) {
    if (filter == _routeDifficultyFilter) return;
    setState(() => _routeDifficultyFilter = filter);
  }

  void _handleFeatureTap(DashboardFeature feature) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${feature.title} is coming soon.'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: green,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          duration: const Duration(seconds: 3),
        ),
      );
  }

  void _handleSightingTap(LocalSighting sighting) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: SightingCard.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) {
        return SightingDetailSheet(
          sighting: sighting,
          onClose: () => Navigator.of(sheetContext).pop(),
        );
      },
    );
  }

  void _handleScanTap() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (routeContext) {
          return ScanPage(onClose: () => Navigator.of(routeContext).pop());
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: IndexedStack(
        index: _selectedTabIndex,
        children: [
          HomePage(
            onFeatureTap: _handleFeatureTap,
            onSightingTap: _handleSightingTap,
          ),
          EcoRoutesPage(
            selectedFilter: _routeDifficultyFilter,
            onFilterChanged: _handleRouteFilterChanged,
          ),
          LocalCommunityPage(onSightingTap: _handleSightingTap),
          const ProfilePage(),
        ],
      ),
      bottomNavigationBar: DashboardBottomNav(
        selectedIndex: _selectedTabIndex,
        onTabSelected: _handleTabSelected,
        onScanTap: _handleScanTap,
      ),
    );
  }
}
