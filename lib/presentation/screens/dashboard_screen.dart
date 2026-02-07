import 'package:flutter/material.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';
import '../../l10n/app_localizations.dart';
import '../../logic/schedule_controller.dart';
import '../widgets/dashboard/time_to_completion_card.dart';
import '../widgets/dashboard/service_completion_card.dart';
import '../widgets/dashboard/soldier_word_card.dart';
import '../widgets/dashboard/rotation_info_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key, required this.controller});

  final ScheduleController controller;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void dispose() {
    // Ensure no lingering listeners
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        // Add safety check for disposed state
        if (!mounted) return const SizedBox.shrink();

        final schedule = widget.controller.schedule;
        if (schedule == null) {
          return Center(
            child: Text(AppLocalizations.of(context).noScheduleConfigured),
          );
        }

        final remaining = widget.controller.remainingFrom(DateTime.now());
        final stats = widget.controller.stats;
        final totalDays =
            schedule.endDate.difference(schedule.startDate).inDays + 1;
        final elapsed = (totalDays - remaining.daysOnly).clamp(0, totalDays);
        final progress = (elapsed / totalDays).clamp(0.0, 1.0);

        return Scaffold(
          appBar: AppBar(
            title: Column(
              children: [
                Image.asset('assets/images/logo.png', height: 48),
                const SizedBox(height: 4),
                const Text(
                  'Service Countdown',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            toolbarHeight: 100,
          ),
          body: ListView(
            padding: EdgeInsets.all(16.s(context)),
            children: [
              TimeToCompletionCard(remaining: remaining),
              SizedBox(height: 16.s(context)),
              ServiceCompletionCard(
                progress: progress,
                elapsed: elapsed,
                total: totalDays,
                schedule: schedule,
              ),
              SizedBox(height: 16.s(context)),
              const SoldierWordCard(),
              SizedBox(height: 16.s(context)),
              RotationInfoCard(stats: stats),
              SizedBox(height: 80.s(context)),
            ],
          ),
        );
      },
    );
  }
}
