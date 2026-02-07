import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';

import '../../l10n/app_localizations.dart';
import '../../logic/schedule_controller.dart';
import '../theme/app_theme.dart';

class SetupScreen extends StatefulWidget {
  const SetupScreen({
    super.key,
    required this.controller,
    required this.onLocaleChange,
  });

  final ScheduleController controller;
  final Function(Locale) onLocaleChange;

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final _dateFormat = DateFormat('MMM dd, yyyy');

  DateTime? _startDate;
  DateTime? _endDate;
  int _campDays = 14;
  int _homeDays = 7;
  bool _includeStartDay = true;

  @override
  void initState() {
    super.initState();
    _syncFromController();
  }

  void _syncFromController() {
    final schedule = widget.controller.schedule;
    if (schedule != null) {
      setState(() {
        _startDate = schedule.startDate;
        _endDate = schedule.endDate;
        _campDays = schedule.campDays;
        _homeDays = schedule.homeDays;
        _includeStartDay = schedule.includeStartDay;
      });
    }
  }

  Future<void> _pickDate({required bool isStart}) async {
    final initialDate = isStart
        ? (_startDate ?? DateTime.now())
        : (_endDate ?? DateTime.now().add(const Duration(days: 365)));

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
              primary: Theme.of(context).colorScheme.primary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isStart) {
          _startDate = picked;
        } else {
          _endDate = picked;
        }
      });
    }
  }

  Future<void> _startTracking() async {
    final l10n = AppLocalizations.of(context);

    if (_startDate == null || _endDate == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.selectBothDates)));
      return;
    }

    if (_endDate!.isBefore(_startDate!)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.endDateAfterStart)));
      return;
    }

    await widget.controller.updateSchedule(
      startDate: _startDate!,
      endDate: _endDate!,
      campDays: _campDays,
      homeDays: _homeDays,
      notificationsEnabled: true,
      includeStartDay: _includeStartDay,
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.scheduleConfigured),
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hasSchedule = widget.controller.schedule != null;
    final totalDays = _startDate != null && _endDate != null
        ? _endDate!.difference(_startDate!).inDays
        : 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(hasSchedule ? l10n.serviceSetup : l10n.initializeService),
        actions: hasSchedule
            ? [
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () async {
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text(l10n.clearSchedule),
                        content: Text(l10n.clearScheduleConfirm),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: Text(l10n.cancel),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(context, true),
                            child: Text(l10n.clear),
                          ),
                        ],
                      ),
                    );
                    if (confirm == true) {
                      await widget.controller.clearSchedule();
                    }
                  },
                ),
              ]
            : null,
      ),
      body: ListView(
        padding: EdgeInsets.all(20.s(context)),
        children: [
          if (!hasSchedule) ...[
            _buildOnboardingHeader(context),
            SizedBox(height: 32.s(context)),
          ],
          _buildSectionTitle(context, l10n.serviceDates),
          SizedBox(height: 12.s(context)),
          _buildDatePicker(
            context,
            label: l10n.startDate,
            date: _startDate,
            icon: Icons.play_circle_outline,
            onTap: () => _pickDate(isStart: true),
          ),
          SizedBox(height: 12.s(context)),
          _buildDatePicker(
            context,
            label: l10n.dischargeDate,
            date: _endDate,
            icon: Icons.event_available,
            onTap: () => _pickDate(isStart: false),
          ),
          if (totalDays > 0)
            Padding(
              padding: EdgeInsets.only(top: 12.s(context)),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 14.ic(context),
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  SizedBox(width: 6.s(context)),
                  Text(
                    l10n.totalDurationText(totalDays, (totalDays ~/ 7)),
                    style: TextStyle(
                      fontSize: 12.f(context),
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          SizedBox(height: 24.s(context)),
          _buildSectionTitle(context, l10n.rotationCycle),
          SizedBox(height: 12.s(context)),
          _buildDayCounter(
            context,
            label: l10n.daysAtCamp,
            subtitle: l10n.onDutyRotation,
            value: _campDays,
            color: AppTheme.campColor,
            onChanged: (value) => setState(() => _campDays = value),
          ),
          SizedBox(height: 12.s(context)),
          _buildDayCounter(
            context,
            label: l10n.daysAtHome,
            subtitle: l10n.leaveRotation,
            value: _homeDays,
            color: AppTheme.homeColor,
            onChanged: (value) => setState(() => _homeDays = value),
          ),
          SizedBox(height: 24.s(context)),
          _buildSectionTitle(context, l10n.options),
          SizedBox(height: 12.s(context)),
          _buildLanguageSelector(context, l10n),
          SizedBox(height: 12.s(context)),
          _buildOptionTile(
            context,
            title: l10n.includeStartDay,
            subtitle: _includeStartDay
                ? l10n.firstDayCountsAsDay1
                : l10n.countStartsNextDay,
            value: _includeStartDay,
            onChanged: (value) => setState(() => _includeStartDay = value),
          ),
          SizedBox(height: 32.s(context)),
          _buildStartButton(context, l10n),
          SizedBox(height: 80.s(context)),
        ],
      ),
    );
  }

  Widget _buildOnboardingHeader(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        Container(
          width: 80.w(context),
          height: 80.w(context),
          decoration: BoxDecoration(
            gradient: AppTheme.primaryGradient,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.military_tech,
            size: 40.ic(context),
            color: Colors.white,
          ),
        ),
        SizedBox(height: 16.s(context)),
        Text(
          l10n.initializeService,
          style: TextStyle(
            fontSize: 24.f(context),
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 8.s(context)),
        Text(
          l10n.onboardingDescription,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14.f(context),
            color: Colors.white60,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 11.f(context),
        fontWeight: FontWeight.w600,
        color: Colors.white70,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildDatePicker(
    BuildContext context, {
    required String label,
    required DateTime? date,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r(context)),
      child: Container(
        padding: EdgeInsets.all(16.s(context)),
        decoration: BoxDecoration(
          color: const Color(0xFF334155),
          borderRadius: BorderRadius.circular(12.r(context)),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.s(context)),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8.r(context)),
              ),
              child: Icon(
                icon,
                color: Theme.of(context).colorScheme.primary,
                size: 20.ic(context),
              ),
            ),
            SizedBox(width: 16.s(context)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 11.f(context),
                      color: Colors.white60,
                      letterSpacing: 0.5,
                    ),
                  ),
                  SizedBox(height: 4.s(context)),
                  Text(
                    date != null
                        ? _dateFormat.format(date)
                        : AppLocalizations.of(context).notSelected,
                    style: TextStyle(
                      fontSize: 16.f(context),
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.calendar_today,
              color: Colors.white30,
              size: 20.ic(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDayCounter(
    BuildContext context, {
    required String label,
    required String subtitle,
    required int value,
    required Color color,
    required ValueChanged<int> onChanged,
  }) {
    return Container(
      padding: EdgeInsets.all(16.s(context)),
      decoration: BoxDecoration(
        color: const Color(0xFF334155),
        borderRadius: BorderRadius.circular(12.r(context)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14.f(context),
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2.s(context)),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 11.f(context),
                    color: Colors.white54,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                onPressed: value > 1 ? () => onChanged(value - 1) : null,
                icon: const Icon(Icons.remove_circle_outline),
                color: Colors.white,
                disabledColor: Colors.white24,
              ),
              Container(
                width: 60.w(context),
                alignment: Alignment.center,
                child: Text(
                  '$value',
                  style: TextStyle(
                    fontSize: 24.f(context),
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => onChanged(value + 1),
                icon: const Icon(Icons.add_circle_outline),
                color: Colors.white,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOptionTile(
    BuildContext context, {
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16.s(context),
        vertical: 12.s(context),
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF334155),
        borderRadius: BorderRadius.circular(12.r(context)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.f(context),
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2.s(context)),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 11.f(context),
                    color: Colors.white54,
                  ),
                ),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeColor: Theme.of(context).colorScheme.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildStartButton(BuildContext context, AppLocalizations l10n) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(12.r(context)),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: _startTracking,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: EdgeInsets.symmetric(vertical: 16.s(context)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r(context)),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.controller.schedule != null
                  ? l10n.updateSchedule
                  : l10n.startTracking,
              style: TextStyle(
                fontSize: 16.f(context),
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
            SizedBox(width: 8.s(context)),
            Icon(Icons.rocket_launch, size: 20.ic(context)),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageSelector(BuildContext context, AppLocalizations l10n) {
    final currentLocale = Localizations.localeOf(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16.s(context),
        vertical: 12.s(context),
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF334155),
        borderRadius: BorderRadius.circular(12.r(context)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.language,
            color: Theme.of(context).colorScheme.primary,
            size: 24.ic(context),
          ),
          SizedBox(width: 16.s(context)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.language,
                  style: TextStyle(
                    fontSize: 14.f(context),
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2.s(context)),
                Text(
                  l10n.selectLanguage,
                  style: TextStyle(
                    fontSize: 11.f(context),
                    color: Colors.white54,
                  ),
                ),
              ],
            ),
          ),
          DropdownButton<String>(
            value: currentLocale.languageCode,
            dropdownColor: const Color(0xFF334155),
            underline: const SizedBox.shrink(),
            icon: Icon(
              Icons.arrow_drop_down,
              color: Colors.white,
              size: 24.ic(context),
            ),
            style: TextStyle(
              fontSize: 14.f(context),
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
            items: [
              DropdownMenuItem(value: 'en', child: Text('English')),
              DropdownMenuItem(value: 'ar', child: Text('العربية')),
            ],
            onChanged: (value) {
              if (value != null) {
                widget.onLocaleChange(Locale(value, ''));
              }
            },
          ),
        ],
      ),
    );
  }
}
