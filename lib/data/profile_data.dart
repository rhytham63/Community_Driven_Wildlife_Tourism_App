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
