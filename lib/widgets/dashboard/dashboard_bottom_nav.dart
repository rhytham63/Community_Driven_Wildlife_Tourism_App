import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class DashboardBottomNav extends StatelessWidget {
  const DashboardBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
    required this.onScanTap,
  });

  final int selectedIndex;
  final ValueChanged<int> onTabSelected;
  final VoidCallback onScanTap;

  static const Color surface = Color(0xFFFFFEFA);
  static const Color green = Color(0xFF204F36);
  static const Color greenTint = Color(0xFFE4EDE2);
  static const Color ink = Color(0xFF213D2D);
  static const Color muted = Color(0xFF657467);
  static const Color white = Colors.white;

  static const double _barHeight = 76;
  static const double _raisedSpace = 28;
  static const double _scanDiameter = 66;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return SizedBox(
      height: _barHeight + _raisedSpace + bottomInset,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: _barHeight + bottomInset,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
                boxShadow: [
                  BoxShadow(
                    color: ink.withValues(alpha: 0.08),
                    blurRadius: 24,
                    offset: const Offset(0, -6),
                  ),
                ],
              ),
              child: Material(
                color: surface,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
                clipBehavior: Clip.antiAlias,
                child: SafeArea(
                  top: false,
                  child: SizedBox(
                    height: _barHeight,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: _NavItem(
                            key: const ValueKey('nav_home'),
                            icon: Icons.home_rounded,
                            label: 'Home',
                            selected: selectedIndex == 0,
                            onTap: () => onTabSelected(0),
                          ),
                        ),
                        Expanded(
                          child: _NavItem(
                            key: const ValueKey('nav_routes'),
                            icon: Icons.route_rounded,
                            label: 'Routes',
                            selected: selectedIndex == 1,
                            onTap: () => onTabSelected(1),
                          ),
                        ),
                        const SizedBox(width: 72),
                        Expanded(
                          child: _NavItem(
                            key: const ValueKey('nav_local'),
                            icon: Icons.people_alt_rounded,
                            label: 'Local',
                            selected: selectedIndex == 2,
                            onTap: () => onTabSelected(2),
                          ),
                        ),
                        Expanded(
                          child: _NavItem(
                            key: const ValueKey('nav_profile'),
                            icon: Icons.person_rounded,
                            label: 'Profile',
                            selected: selectedIndex == 3,
                            onTap: () => onTabSelected(3),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Center(
              child: _ScanButton(
                key: const ValueKey('dashboard_scan_button'),
                diameter: _scanDiameter,
                onTap: onScanTap,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color =
        selected ? DashboardBottomNav.green : DashboardBottomNav.muted;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
            decoration: BoxDecoration(
              color:
                  selected ? DashboardBottomNav.greenTint : Colors.transparent,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Icon(icon, size: 22, color: color),
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                maxLines: 1,
                style: GoogleFonts.karla(
                  fontSize: 11.5,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                  color: color,
                  height: 1.2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScanButton extends StatelessWidget {
  const _ScanButton({super.key, required this.diameter, required this.onTap});

  final double diameter;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Scan a sighting QR code',
      child: Container(
        width: diameter,
        height: diameter,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: DashboardBottomNav.surface,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: DashboardBottomNav.green.withValues(alpha: 0.3),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          color: DashboardBottomNav.green,
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: const Center(
              child: Icon(
                Icons.qr_code_scanner_rounded,
                size: 28,
                color: DashboardBottomNav.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
