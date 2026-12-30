import 'package:material_ui/material_ui.dart';

const String kProfileName = 'Explorer';
const String kProfileRole = 'Wildlife Explorer · Bardiya National Park';

const List<({String label, String value})> kProfileStats = [
  (label: 'Sightings', value: '12'),
  (label: 'Routes', value: '3'),
  (label: 'Stories', value: '5'),
];

const List<({IconData icon, String title, String subtitle})> kProfileDetails = [
  (
    icon: Icons.notifications_none_rounded,
    title: 'Notifications',
    subtitle: 'Sighting alerts for Bardiya',
  ),
  (
    icon: Icons.download_for_offline_rounded,
    title: 'Offline maps',
    subtitle: 'Bardiya National Park · Saved',
  ),
  (
    icon: Icons.info_outline_rounded,
    title: 'About',
    subtitle: 'Wildlife Tourism · Version 1.0.0',
  ),
];

const List<
    ({
      String id,
      IconData icon,
      String title,
      String subtitle,
      bool defaultValue,
    })> kProfilePreferences = [
  (
    id: 'sighting_alerts',
    icon: Icons.notifications_active_rounded,
    title: 'Sighting alerts',
    subtitle: 'Get notified when new sightings are shared nearby',
    defaultValue: true,
  ),
  (
    id: 'route_updates',
    icon: Icons.alt_route_rounded,
    title: 'Route updates',
    subtitle: 'Trail closures and low-impact route changes',
    defaultValue: true,
  ),
  (
    id: 'community_replies',
    icon: Icons.forum_rounded,
    title: 'Community replies',
    subtitle: 'Mentions and replies from local guides',
    defaultValue: false,
  ),
];
