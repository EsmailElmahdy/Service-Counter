import 'package:flutter/material.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';

import '../../l10n/app_localizations.dart';
import '../../logic/schedule_controller.dart';
import '../theme/app_theme.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key, required this.controller});

  final ScheduleController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final schedule = controller.schedule;
        if (schedule == null) {
          return Scaffold(
            body: Center(
              child: Text(AppLocalizations.of(context).noScheduleConfigured),
            ),
          );
        }

        final remaining = controller.remainingFrom(DateTime.now());
        final totalDays =
            schedule.endDate.difference(schedule.startDate).inDays + 1;
        final elapsed = totalDays - remaining.daysOnly;
        final progress = elapsed / totalDays;

        return Scaffold(
          appBar: AppBar(
            title: Text(AppLocalizations.of(context).serviceStatistics),
          ),
          body: ListView(
            padding: EdgeInsets.all(16.s(context)),
            children: [
              _buildMissionProgress(context, progress),
              SizedBox(height: 16.s(context)),
              _buildTimeStats(context, elapsed, remaining.daysOnly),
              SizedBox(height: 80.s(context)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMissionProgress(BuildContext context, double progress) {
    return Container(
      padding: EdgeInsets.all(24.s(context)),
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(20.r(context)),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.track_changes,
                color: Colors.white70,
                size: 16.ic(context),
              ),
              SizedBox(width: 8.s(context)),
              Text(
                AppLocalizations.of(context).missionProgress.toUpperCase(),
                style: TextStyle(
                  fontSize: 11.f(context),
                  color: Colors.white70,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.s(context)),
          Text(
            AppLocalizations.of(context).activeDeployment,
            style: TextStyle(
              fontSize: 20.f(context),
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16.s(context)),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${(progress * 100).toStringAsFixed(0)}%',
                style: TextStyle(
                  fontSize: 48.f(context),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1,
                ),
              ),
              SizedBox(width: 8.s(context)),
              Padding(
                padding: EdgeInsets.only(bottom: 8.s(context)),
                child: Text(
                  AppLocalizations.of(context).complete,
                  style: TextStyle(
                    fontSize: 16.f(context),
                    color: Colors.white70,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.s(context)),
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r(context)),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8.s(context),
              backgroundColor: Colors.white.withOpacity(0.2),
              valueColor: const AlwaysStoppedAnimation(Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeStats(BuildContext context, int elapsed, int remaining) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            context,
            label: AppLocalizations.of(context).timeServed.toUpperCase(),
            value: AppLocalizations.of(context).daysCount(elapsed),
            color: AppTheme.homeColor,
            icon: Icons.check_circle_outline,
          ),
        ),
        SizedBox(width: 12.s(context)),
        Expanded(
          child: _buildStatCard(
            context,
            label: AppLocalizations.of(context).remaining.toUpperCase(),
            value: AppLocalizations.of(context).daysCount(remaining),
            color: AppTheme.campColor,
            icon: Icons.pending_outlined,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required String label,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: EdgeInsets.all(20.s(context)),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16.r(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 16.ic(context)),
              SizedBox(width: 6.s(context)),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10.f(context),
                  color: Colors.white54,
                  letterSpacing: 1,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.s(context)),
          Text(
            value,
            style: TextStyle(
              fontSize: 24.f(context),
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
