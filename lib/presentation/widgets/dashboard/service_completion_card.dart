import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';
import '../../../data/models/duty_schedule.dart';
import '../../../l10n/app_localizations.dart';

class ServiceCompletionCard extends StatelessWidget {
  const ServiceCompletionCard({
    super.key,
    required this.progress,
    required this.elapsed,
    required this.total,
    required this.schedule,
  });

  final double progress;
  final int elapsed;
  final int total;
  final DutySchedule schedule;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(24.s(context)),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20.r(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.trending_up,
                color: Colors.white70,
                size: 16.ic(context),
              ),
              SizedBox(width: 8.s(context)),
              Text(
                AppLocalizations.of(context).serviceCompletion.toUpperCase(),
                style: TextStyle(
                  fontSize: 11.f(context),
                  color: Colors.white70,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.s(context)),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${(progress * 100).toStringAsFixed(1)}%',
                style: TextStyle(
                  fontSize: 42.f(context),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              Text(
                AppLocalizations.of(context).daysCount(elapsed),
                style: TextStyle(
                  fontSize: 13.f(context),
                  color: Colors.white54,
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
              backgroundColor: Colors.white10,
              valueColor: AlwaysStoppedAnimation(
                Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
          SizedBox(height: 12.s(context)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${AppLocalizations.of(context).enlisted.toUpperCase()}: ${DateFormat('dd MMM yyyy').format(schedule.startDate)}',
                style: TextStyle(
                  fontSize: 10.f(context),
                  color: Colors.white54,
                ),
              ),
              Text(
                '${AppLocalizations.of(context).ets.toUpperCase()}: ${DateFormat('dd MMM yyyy').format(schedule.endDate)}',
                style: TextStyle(
                  fontSize: 10.f(context),
                  color: Colors.white54,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
