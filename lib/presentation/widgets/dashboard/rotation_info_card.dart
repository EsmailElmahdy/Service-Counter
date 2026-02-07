import 'package:flutter/material.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';
import '../../../l10n/app_localizations.dart';
import '../../../logic/schedule_controller.dart';
import '../../theme/app_theme.dart';
import 'rotation_card.dart';

class RotationInfoCard extends StatelessWidget {
  const RotationInfoCard({super.key, required this.stats});

  final ScheduleStats stats;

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
          Text(
            AppLocalizations.of(context).currentRotation.toUpperCase(),
            style: TextStyle(
              fontSize: 11.f(context),
              color: Colors.white70,
              letterSpacing: 1.2,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 16.s(context)),
          Row(
            children: [
              Expanded(
                child: RotationCard(
                  label: AppLocalizations.of(context).campDays,
                  value: '${stats.campDays}',
                  color: AppTheme.campColor,
                  icon: Icons.military_tech,
                ),
              ),
              SizedBox(width: 12.s(context)),
              Expanded(
                child: RotationCard(
                  label: AppLocalizations.of(context).homeDays,
                  value: '${stats.homeDays}',
                  color: AppTheme.homeColor,
                  icon: Icons.home,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
