import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/monthly_board_screen.dart';
import 'screens/prayer_times_screen.dart';
import 'screens/statistics_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/feature_hub_screen.dart';
import 'widgets/apk_download_banner.dart';
import 'theme/app_theme.dart';
import 'l10n/app_strings.dart';
import 'providers/settings_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    MonthlyBoardScreen(),
    PrayerTimesScreen(),
    StatisticsScreen(),
    SettingsScreen(),
    FeatureHubScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Consumer<SettingsProvider>(
      builder: (context, settings, _) {
        return Stack(
          children: [
            Scaffold(
              body: IndexedStack(
                index: _currentIndex,
                children: _screens,
              ),
              bottomNavigationBar: Container(
                decoration: BoxDecoration(
                  color: isDark ? AppTheme.darkSurface : AppTheme.lightSurface,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 10,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildNavItem(
                            0, Icons.grid_view_rounded, t(context, 'nav_board'), isDark),
                        _buildNavItem(
                            1, Icons.mosque_rounded, t(context, 'nav_prayer'), isDark),
                        _buildNavItem(
                            2, Icons.bar_chart_rounded, t(context, 'nav_stats'), isDark),
                        _buildNavItem(
                            3, Icons.settings_rounded, t(context, 'nav_settings'), isDark),
                        _buildNavItem(
                            4, Icons.apps_rounded, t(context, 'nav_more'), isDark),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const ApkDownloadBanner(),
          ],
        );
      },
    );
  }

  Widget _buildNavItem(
      int index, IconData icon, String label, bool isDark) {
    final isActive = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(
          horizontal: isActive ? 16 : 12,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: isActive
              ? AppTheme.primaryGreen.withValues(alpha: 0.12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 22,
              color: isActive
                  ? AppTheme.primaryGreen
                  : (isDark
                      ? AppTheme.darkTextSecondary
                      : AppTheme.lightTextSecondary),
            ),
            if (isActive) ...[
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primaryGreen,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
