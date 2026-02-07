import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../data/models/duty_day_type.dart';
import '../../l10n/app_localizations.dart';
import '../../logic/schedule_controller.dart';
import '../theme/app_theme.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key, required this.controller});

  final ScheduleController controller;

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final schedule = widget.controller.schedule;
        if (schedule == null) {
          return Scaffold(
            body: Center(
              child: Text(AppLocalizations.of(context).noScheduleConfigured),
            ),
          );
        }

        final firstDay = schedule.startDate;
        final lastDay = schedule.endDate;

        if (_focusedDay.isBefore(firstDay)) {
          _focusedDay = firstDay;
        } else if (_focusedDay.isAfter(lastDay)) {
          _focusedDay = lastDay;
        }

        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            title: Text(AppLocalizations.of(context).serviceCalendar),
          ),
          body: ListView(
            padding: EdgeInsets.all(16.s(context)),
            children: [
              _buildNextLeaveCard(context),
              SizedBox(height: 16.s(context)),
              _buildCalendarCard(context, firstDay, lastDay),
              SizedBox(height: 16.s(context)),
              _buildLegendCard(context),
              SizedBox(height: 80.s(context)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildNextLeaveCard(BuildContext context) {
    final today = DateTime.now();
    DateTime? nextHomeDay;
    int? daysUntilHome;

    // Find next home day
    var checkDate = DateTime(today.year, today.month, today.day);
    final schedule = widget.controller.schedule!;
    final endDate = schedule.endDate;

    while (checkDate.isBefore(endDate) || checkDate.isAtSameMomentAs(endDate)) {
      final dayType = widget.controller.dayTypeFor(checkDate);
      if (dayType == DutyDayType.home && checkDate.isAfter(today)) {
        nextHomeDay = checkDate;
        daysUntilHome = checkDate.difference(today).inDays;
        break;
      }
      checkDate = checkDate.add(const Duration(days: 1));
    }

    return Container(
      padding: EdgeInsets.all(24.s(context)),
      decoration: BoxDecoration(
        gradient: AppTheme.successGradient,
        borderRadius: BorderRadius.circular(20.r(context)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.homeColor.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.s(context)),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12.r(context)),
            ),
            child: Icon(Icons.home, color: Colors.white, size: 32.ic(context)),
          ),
          SizedBox(width: 16.s(context)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.event_outlined,
                      size: 12.ic(context),
                      color: Colors.white70,
                    ),
                    SizedBox(width: 4.s(context)),
                    Text(
                      AppLocalizations.of(context).nextLeaveIn.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10.f(context),
                        color: Colors.white70,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4.s(context)),
                Text(
                  daysUntilHome != null
                      ? AppLocalizations.of(context).daysCount(daysUntilHome)
                      : AppLocalizations.of(context).na,
                  style: TextStyle(
                    fontSize: 32.f(context),
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                if (nextHomeDay != null)
                  Text(
                    '${AppLocalizations.of(context).starting} ${DateFormat('MMM dd').format(nextHomeDay)}',
                    style: TextStyle(
                      fontSize: 12.f(context),
                      color: Colors.white70,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarCard(
    BuildContext context,
    DateTime firstDay,
    DateTime lastDay,
  ) {
    return Container(
      padding: EdgeInsets.all(16.s(context)),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20.r(context)),
      ),
      child: Column(
        children: [
          TableCalendar(
            focusedDay: _focusedDay,
            firstDay: firstDay,
            lastDay: lastDay,
            selectedDayPredicate: (day) => isSameDay(day, _selectedDay),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            onPageChanged: (focusedDay) {
              setState(() {
                _focusedDay = focusedDay;
              });
            },
            headerStyle: HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
              titleTextStyle: TextStyle(
                fontSize: 16.f(context),
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              leftChevronIcon: Icon(
                Icons.chevron_left,
                color: Colors.white,
                size: 24.ic(context),
              ),
              rightChevronIcon: Icon(
                Icons.chevron_right,
                color: Colors.white,
                size: 24.ic(context),
              ),
            ),
            daysOfWeekStyle: DaysOfWeekStyle(
              weekdayStyle: TextStyle(
                fontSize: 11.f(context),
                color: Colors.white54,
                fontWeight: FontWeight.w600,
              ),
              weekendStyle: TextStyle(
                fontSize: 11.f(context),
                color: Colors.white54,
                fontWeight: FontWeight.w600,
              ),
            ),
            calendarStyle: CalendarStyle(
              cellMargin: EdgeInsets.all(4.s(context)),
              defaultTextStyle: TextStyle(
                fontSize: 14.f(context),
                color: Colors.white,
              ),
              weekendTextStyle: TextStyle(
                fontSize: 14.f(context),
                color: Colors.white,
              ),
              outsideDaysVisible: false,
              todayDecoration: BoxDecoration(
                color: AppTheme.todayColor.withOpacity(0.3),
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.todayColor, width: 2),
              ),
              selectedDecoration: BoxDecoration(
                color: AppTheme.todayColor,
                shape: BoxShape.circle,
              ),
            ),
            calendarBuilders: CalendarBuilders(
              defaultBuilder: (context, day, _) => _buildDayCell(day),
              todayBuilder: (context, day, _) =>
                  _buildDayCell(day, isToday: true),
              selectedBuilder: (context, day, _) =>
                  _buildDayCell(day, isSelected: true),
              outsideBuilder: (context, day, _) =>
                  _buildDayCell(day, isOutside: true),
            ),
          ),
          if (_selectedDay != null) ...[
            SizedBox(height: 16.s(context)),
            _buildSelectedDayInfo(context),
          ],
        ],
      ),
    );
  }

  Widget _buildDayCell(
    DateTime day, {
    bool isToday = false,
    bool isSelected = false,
    bool isOutside = false,
  }) {
    if (isOutside) {
      return const SizedBox.shrink();
    }

    final type = widget.controller.dayTypeFor(day);
    Color? backgroundColor;
    Color? borderColor;

    if (type == DutyDayType.camp) {
      backgroundColor = AppTheme.campColor;
    } else if (type == DutyDayType.home) {
      backgroundColor = AppTheme.homeColor;
    }

    if (isToday) {
      borderColor = AppTheme.todayColor;
    }

    if (isSelected) {
      borderColor = Colors.white;
    }

    return Container(
      margin: EdgeInsets.all(2.s(context)),
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
        border: borderColor != null
            ? Border.all(color: borderColor, width: 2)
            : null,
      ),
      alignment: Alignment.center,
      child: Text(
        '${day.day}',
        style: TextStyle(
          fontSize: 13.f(context),
          fontWeight: isToday || isSelected
              ? FontWeight.bold
              : FontWeight.normal,
          color: backgroundColor != null ? Colors.white : Colors.white70,
        ),
      ),
    );
  }

  Widget _buildSelectedDayInfo(BuildContext context) {
    final type = widget.controller.dayTypeFor(_selectedDay!);
    final dateStr = DateFormat('EEEE, MMMM dd').format(_selectedDay!);

    return Container(
      padding: EdgeInsets.all(16.s(context)),
      decoration: BoxDecoration(
        color: const Color(0xFF334155),
        borderRadius: BorderRadius.circular(12.r(context)),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.s(context)),
            decoration: BoxDecoration(
              color: type == DutyDayType.camp
                  ? AppTheme.campColor.withOpacity(0.2)
                  : type == DutyDayType.home
                  ? AppTheme.homeColor.withOpacity(0.2)
                  : Colors.white10,
              borderRadius: BorderRadius.circular(8.r(context)),
            ),
            child: Icon(
              type == DutyDayType.camp
                  ? Icons.military_tech
                  : type == DutyDayType.home
                  ? Icons.home
                  : Icons.event,
              color: type == DutyDayType.camp
                  ? AppTheme.campColor
                  : type == DutyDayType.home
                  ? AppTheme.homeColor
                  : Colors.white54,
              size: 20.ic(context),
            ),
          ),
          SizedBox(width: 12.s(context)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dateStr,
                  style: TextStyle(
                    fontSize: 13.f(context),
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2.s(context)),
                Text(
                  type == DutyDayType.camp
                      ? AppLocalizations.of(context).atCamp
                      : type == DutyDayType.home
                      ? AppLocalizations.of(context).atHome
                      : AppLocalizations.of(context).noRotationData,
                  style: TextStyle(
                    fontSize: 11.f(context),
                    color: Colors.white54,
                  ),
                ),
              ],
            ),
          ),
          if (isSameDay(_selectedDay!, DateTime.now()))
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 8.s(context),
                vertical: 4.s(context),
              ),
              decoration: BoxDecoration(
                color: AppTheme.todayColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(6.r(context)),
              ),
              child: Text(
                AppLocalizations.of(context).today.toUpperCase(),
                style: TextStyle(
                  fontSize: 10.f(context),
                  color: AppTheme.todayColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildLegendCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.s(context)),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16.r(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context).rotationLegend.toUpperCase(),
            style: TextStyle(
              fontSize: 11.f(context),
              fontWeight: FontWeight.w600,
              color: Colors.white70,
              letterSpacing: 1.2,
            ),
          ),
          SizedBox(height: 16.s(context)),
          _buildLegendItem(
            context,
            color: AppTheme.campColor,
            icon: Icons.military_tech,
            label: AppLocalizations.of(context).atCamp,
            subtitle: AppLocalizations.of(
              context,
            ).daysCount(widget.controller.stats.campDays),
          ),
          SizedBox(height: 12.s(context)),
          _buildLegendItem(
            context,
            color: AppTheme.homeColor,
            icon: Icons.home,
            label: AppLocalizations.of(context).atHome,
            subtitle: AppLocalizations.of(
              context,
            ).daysCount(widget.controller.stats.homeDays),
          ),
          SizedBox(height: 12.s(context)),
          Divider(color: Colors.white10, height: 1),
          SizedBox(height: 12.s(context)),
        ],
      ),
    );
  }

  Widget _buildLegendItem(
    BuildContext context, {
    required Color color,
    required IconData icon,
    required String label,
    required String subtitle,
  }) {
    return Row(
      children: [
        Container(
          width: 32.w(context),
          height: 32.w(context),
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          child: Icon(icon, color: Colors.white, size: 16.ic(context)),
        ),
        SizedBox(width: 12.s(context)),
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
      ],
    );
  }
}
