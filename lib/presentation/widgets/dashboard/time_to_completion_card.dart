import 'package:flutter/material.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';
import '../../../l10n/app_localizations.dart';
import '../../../logic/schedule_controller.dart';
import '../../theme/app_theme.dart';
import 'time_format_display.dart';

class TimeToCompletionCard extends StatelessWidget {
  const TimeToCompletionCard({super.key, required this.remaining});

  final RemainingTime remaining;

  @override
  Widget build(BuildContext context) {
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
                Icons.access_time_outlined,
                color: Colors.white70,
                size: 16.ic(context),
              ),
              SizedBox(width: 8.s(context)),
              Text(
                AppLocalizations.of(context).timeToCompletion.toUpperCase(),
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
                '${remaining.daysOnly}',
                style: TextStyle(
                  fontSize: 56.f(context),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1,
                ),
              ),
              SizedBox(width: 8.s(context)),
              Padding(
                padding: EdgeInsets.only(bottom: 8.s(context)),
                child: Text(
                  AppLocalizations.of(context).days.toUpperCase(),
                  style: TextStyle(
                    fontSize: 16.f(context),
                    color: Colors.white70,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 24.s(context)),
          Row(
            children: [
              Expanded(
                child: TimeFormatDisplay(
                  label: AppLocalizations.of(
                    context,
                  ).standardFormat.toUpperCase(),
                  value: AppLocalizations.of(
                    context,
                  ).monthsDaysFormat(remaining.months, remaining.days),
                ),
              ),
              SizedBox(width: 16.s(context)),
              Expanded(
                child: TimeFormatDisplay(
                  label: AppLocalizations.of(
                    context,
                  ).militaryFormat.toUpperCase(),
                  value: AppLocalizations.of(context).yearsMonthsDaysFormat(
                    remaining.years,
                    remaining.months,
                    remaining.days,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
