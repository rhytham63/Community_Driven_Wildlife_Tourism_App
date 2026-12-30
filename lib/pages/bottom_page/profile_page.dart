import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/profile_data.dart';
import '../../widgets/dashboard/dashboard_page_header.dart';
import '../../widgets/dashboard/section_title.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    required this.preferences,
    required this.onPreferenceChanged,
  });

  final Map<String, bool> preferences;
  final void Function(String id, bool value) onPreferenceChanged;

  static const Color cream = Color(0xFFF6F1E7);
  static const Color white = Color(0xFFFFFEFA);
  static const Color green = Color(0xFF204F36);
  static const Color greenTint = Color(0xFFE4EDE2);
  static const Color border = Color(0xFFD5DFD0);
  static const Color ink = Color(0xFF213D2D);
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
                    icon: Icons.person_rounded,
                    title: 'Your Profile',
                    subtitle: 'Your wildlife journey so far',
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: white,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: border),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 58,
                                    height: 58,
                                    decoration: const BoxDecoration(
                                      color: greenTint,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.person_rounded,
                                      size: 30,
                                      color: green,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          kProfileName,
                                          style: GoogleFonts.aleo(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            color: ink,
                                            height: 1.2,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          kProfileRole,
                                          style: GoogleFonts.karla(
                                            fontSize: 13,
                                            color: muted,
                                            height: 1.3,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 18),
                              Container(height: 1, color: border),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  for (var i = 0;
                                      i < kProfileStats.length;
                                      i++) ...[
                                    if (i > 0) const SizedBox(width: 10),
                                    Expanded(
                                      child: _ProfileStat(
                                        label: kProfileStats[i].label,
                                        value: kProfileStats[i].value,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 26),
                        const SectionTitle(title: 'Account'),
                        Container(
                          decoration: BoxDecoration(
                            color: white,
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(color: border),
                          ),
                          child: Column(
                            children: [
                              for (var i = 0;
                                  i < kProfileDetails.length;
                                  i++) ...[
                                if (i > 0)
                                  Container(
                                    height: 1,
                                    color: border,
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                    ),
                                  ),
                                _ProfileDetailRow(
                                  icon: kProfileDetails[i].icon,
                                  title: kProfileDetails[i].title,
                                  subtitle: kProfileDetails[i].subtitle,
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 26),
                        const SectionTitle(title: 'Preferences'),
                        Container(
                          decoration: BoxDecoration(
                            color: white,
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(color: border),
                          ),
                          child: Column(
                            children: [
                              for (var i = 0;
                                  i < kProfilePreferences.length;
                                  i++) ...[
                                if (i > 0)
                                  Container(
                                    height: 1,
                                    color: border,
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                    ),
                                  ),
                                _ProfilePreferenceRow(
                                  icon: kProfilePreferences[i].icon,
                                  title: kProfilePreferences[i].title,
                                  subtitle: kProfilePreferences[i].subtitle,
                                  value:
                                      preferences[kProfilePreferences[i].id] ??
                                          kProfilePreferences[i].defaultValue,
                                  onChanged: (value) => onPreferenceChanged(
                                    kProfilePreferences[i].id,
                                    value,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          'Profile editing is coming soon.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.karla(
                            fontSize: 12.5,
                            color: muted,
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

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            value,
            style: GoogleFonts.aleo(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: ProfilePage.green,
              height: 1.1,
            ),
          ),
        ),
        const SizedBox(height: 3),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            label,
            style: GoogleFonts.karla(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: ProfilePage.muted,
              height: 1.2,
            ),
          ),
        ),
      ],
    );
  }
}

class _ProfilePreferenceRow extends StatelessWidget {
  const _ProfilePreferenceRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 10, 10, 10),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: ProfilePage.greenTint,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: ProfilePage.green),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.karla(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: ProfilePage.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: GoogleFonts.karla(
                    fontSize: 12,
                    color: ProfilePage.muted,
                    height: 1.25,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Switch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: ProfilePage.green,
            activeThumbColor: Colors.white,
            inactiveThumbColor: ProfilePage.white,
            inactiveTrackColor: ProfilePage.border,
            trackOutlineColor: const WidgetStatePropertyAll(
              ProfilePage.border,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileDetailRow extends StatelessWidget {
  const _ProfileDetailRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: ProfilePage.greenTint,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: ProfilePage.green),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.karla(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: ProfilePage.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.karla(
                    fontSize: 12,
                    color: ProfilePage.muted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
