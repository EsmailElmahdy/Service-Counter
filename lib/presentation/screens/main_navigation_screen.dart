import 'package:flutter/material.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';

import '../../l10n/app_localizations.dart';
import '../../logic/schedule_controller.dart';
import 'calendar_screen.dart';
import 'dashboard_screen.dart';
import 'setup_screen.dart';
import 'statistics_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({
    super.key,
    required this.controller,
    required this.onLocaleChange,
  });

  final ScheduleController controller;
  final Function(Locale) onLocaleChange;

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final hasSchedule = widget.controller.schedule != null;

        if (!hasSchedule) {
          return SetupScreen(
            controller: widget.controller,
            onLocaleChange: widget.onLocaleChange,
          );
        }

        return Scaffold(
          body: IndexedStack(
            index: _currentIndex,
            children: [
              DashboardScreen(controller: widget.controller),
              CalendarScreen(controller: widget.controller),
              StatisticsScreen(controller: widget.controller),
              SetupScreen(
                controller: widget.controller,
                onLocaleChange: widget.onLocaleChange,
              ),
            ],
          ),
          bottomNavigationBar: _buildBottomNav(context, l10n),
        );
      },
    );
  }

  Widget _buildBottomNav(BuildContext context, AppLocalizations l10n) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 8.s(context),
            vertical: 8.s(context),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                context,
                icon: Icons.dashboard_outlined,
                activeIcon: Icons.dashboard,
                label: l10n.navOverview,
                index: 0,
              ),
              _buildNavItem(
                context,
                icon: Icons.calendar_month_outlined,
                activeIcon: Icons.calendar_month,
                label: l10n.navCalendar,
                index: 1,
              ),
              _buildNavItem(
                context,
                icon: Icons.bar_chart_outlined,
                activeIcon: Icons.bar_chart,
                label: l10n.navStats,
                index: 2,
              ),
              _buildNavItem(
                context,
                icon: Icons.settings_outlined,
                activeIcon: Icons.settings,
                label: l10n.navSetup,
                index: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
  }) {
    final isActive = _currentIndex == index;
    final theme = Theme.of(context);

    return InkWell(
      onTap: () => setState(() => _currentIndex = index),
      borderRadius: BorderRadius.circular(12.r(context)),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 16.s(context),
          vertical: 8.s(context),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isActive ? activeIcon : icon,
              color: isActive ? theme.colorScheme.primary : Colors.grey,
              size: 24.ic(context),
            ),
            SizedBox(height: 4.s(context)),
            Text(
              label,
              style: TextStyle(
                fontSize: 11.f(context),
                color: isActive ? theme.colorScheme.primary : Colors.grey,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
