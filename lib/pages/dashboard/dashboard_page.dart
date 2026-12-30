import 'package:material_ui/material_ui.dart';

import '../../data/profile_data.dart';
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
  bool _hasRefreshed = false;
  final Map<String, bool> _preferences = {
    for (final preference in kProfilePreferences)
      preference.id: preference.defaultValue,
  };
  final TextEditingController _scanCodeController = TextEditingController();
  final TextEditingController _sightingSearchController =
      TextEditingController();
  String _sightingQuery = '';

  static const Color cream = Color(0xFFF6F1E7);
  static const Color green = Color(0xFF204F36);

  @override
  void dispose() {
    _scanCodeController.dispose();
    _sightingSearchController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          backgroundColor: green,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          duration: const Duration(seconds: 3),
        ),
      );
  }

  void _handleTabSelected(int index) {
    if (index == _selectedTabIndex) return;
    setState(() => _selectedTabIndex = index);
  }

  void _handleRouteFilterChanged(String filter) {
    if (filter == _routeDifficultyFilter) return;
    setState(() => _routeDifficultyFilter = filter);
  }

  void _handleFeatureTap(DashboardFeature feature) {
    _showMessage('${feature.title} is coming soon.');
  }

  void _handleSightingQueryChanged(String query) {
    setState(() => _sightingQuery = query);
  }

  void _handleSightingSearchCleared() {
    _sightingSearchController.clear();
    setState(() => _sightingQuery = '');
  }

  void _handlePreferenceChanged(String id, bool value) {
    setState(() => _preferences[id] = value);
    final title = kProfilePreferences
        .firstWhere((preference) => preference.id == id)
        .title;
    _showMessage('$title ${value ? 'enabled' : 'disabled'}.');
  }

  Future<void> _handleRefresh() async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    setState(() => _hasRefreshed = true);
    _showMessage('Sightings refreshed.');
  }

  void _handleScanCodeSubmit(String code) {
    final normalized = code.trim().toUpperCase();
    final isValid = RegExp(r'^[A-Z0-9]{6}$').hasMatch(normalized);
    if (isValid) {
      _scanCodeController.clear();
      FocusManager.instance.primaryFocus?.unfocus();
      _showMessage('Code $normalized linked to your sightings.');
    } else {
      _showMessage('Enter a valid 6-character sighting code.');
    }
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
          return ScanPage(
            codeController: _scanCodeController,
            onSubmitCode: _handleScanCodeSubmit,
            onClose: () => Navigator.of(routeContext).pop(),
          );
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
            onRefresh: _handleRefresh,
            hasRefreshed: _hasRefreshed,
          ),
          EcoRoutesPage(
            selectedFilter: _routeDifficultyFilter,
            onFilterChanged: _handleRouteFilterChanged,
          ),
          LocalCommunityPage(
            onSightingTap: _handleSightingTap,
            searchController: _sightingSearchController,
            query: _sightingQuery,
            onQueryChanged: _handleSightingQueryChanged,
            onClearSearch: _handleSightingSearchCleared,
          ),
          ProfilePage(
            preferences: _preferences,
            onPreferenceChanged: _handlePreferenceChanged,
          ),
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
