import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../controllers/theme_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/silky_button.dart';
import '../utils/silky_page_route.dart';
import 'dashboard_screen.dart';
import 'telemetry_screen.dart';
import 'sessions_screen.dart';
import 'profile_screen.dart';
import 'personal_setup_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 1; // Default to Live Telemetry screen as per mockup design

  final List<Widget> _screens = const [
    DashboardScreen(),
    TelemetryScreen(),
    SessionsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TelemetryColors.background,

      // TopAppBar
      appBar: AppBar(
        backgroundColor: TelemetryColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleSpacing: 16,
        title: Row(
          children: const [
            Icon(
              Icons.account_circle,
              color: TelemetryColors.primary,
              size: 28,
            ),
            SizedBox(width: 10),
            Text(
              'Telemetry OS',
              style: TextStyle(
                fontFamily: 'Hanken Grotesk',
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: TelemetryColors.primary,
              ),
            ),
          ],
        ),
        actions: [
          ListenableBuilder(
            listenable: ThemeController(),
            builder: (context, child) {
              final bool isDark = ThemeController().isDarkMode;
              return IconButton(
                icon: Icon(
                  isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                  color: isDark ? TelemetryColors.primaryFixed : TelemetryColors.onSurfaceVariant,
                ),
                tooltip: 'Alternar Modo Oscuro OLED',
                onPressed: () {
                  HapticFeedback.lightImpact();
                  ThemeController().toggleTheme();
                },
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings, color: TelemetryColors.onSurfaceVariant),
            onPressed: () {
              Navigator.of(context).push(
                SilkyPageRoute(
                  page: const PersonalSetupScreen(),
                ),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),

      // Screen Content
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),

      // Bottom Navigation Bar matching design mockup
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: TelemetryColors.surfaceContainerLowest,
          boxShadow: [
            BoxShadow(
              color: TelemetryColors.cardShadow,
              blurRadius: 20,
              offset: Offset(0, -4),
            ),
          ],
        ),
        padding: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 20),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                index: 0,
                icon: Icons.dashboard_outlined,
                activeIcon: Icons.dashboard,
                label: 'Inicio',
              ),
              _buildNavItem(
                index: 1,
                icon: Icons.speed_outlined,
                activeIcon: Icons.speed,
                label: 'Telemetría',
              ),
              _buildNavItem(
                index: 2,
                icon: Icons.timer_outlined,
                activeIcon: Icons.timer,
                label: 'Sesiones',
              ),
              _buildNavItem(
                index: 3,
                icon: Icons.person_outline,
                activeIcon: Icons.person,
                label: 'Perfil',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required IconData activeIcon,
    required String label,
  }) {
    final bool isSelected = _currentIndex == index;

    return SilkyButton(
      onTap: () {
        HapticFeedback.selectionClick();
        setState(() {
          _currentIndex = index;
        });
      },
      borderRadius: BorderRadius.circular(24),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? TelemetryColors.primaryContainer
              : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? activeIcon : icon,
              size: 22,
              color: isSelected
                  ? TelemetryColors.onPrimaryContainer
                  : TelemetryColors.onSurfaceVariant,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected
                    ? TelemetryColors.onPrimaryContainer
                    : TelemetryColors.onSurfaceVariant,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
