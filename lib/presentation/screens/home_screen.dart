import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';
import '../../data/models/duty_day_type.dart';
import '../../l10n/app_localizations.dart';
import '../../logic/schedule_controller.dart';
import '../widgets/section_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.controller});

  final ScheduleController controller;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _startController = TextEditingController();
  final _endController = TextEditingController();
  final _campController = TextEditingController();
  final _homeController = TextEditingController();

  final _dateFormat = DateFormat('yyyy-MM-dd');

  DateTime? _startDate;
  DateTime? _endDate;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  bool _notificationsEnabled = true;
  bool _includeStartDay = true;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_syncFromController);
    _syncFromController();
  }

  @override
  void dispose() {
    widget.controller.removeListener(_syncFromController);
    _startController.dispose();
    _endController.dispose();
    _campController.dispose();
    _homeController.dispose();
    super.dispose();
  }

  void _syncFromController() {
    final schedule = widget.controller.schedule;
    if (schedule == null) {
      _startDate = null;
      _endDate = null;
      _startController.text = '';
      _endController.text = '';
      _campController.text = '';
      _homeController.text = '';
      _notificationsEnabled = true;
      _includeStartDay = true;
      setState(() {});
      return;
    }

    if (_startDate != schedule.startDate) {
      _startDate = schedule.startDate;
      _startController.text = _dateFormat.format(schedule.startDate);
    }

    if (_endDate != schedule.endDate) {
      _endDate = schedule.endDate;
      _endController.text = _dateFormat.format(schedule.endDate);
    }

    _campController.text = schedule.campDays.toString();
    _homeController.text = schedule.homeDays.toString();
    _notificationsEnabled = schedule.notificationsEnabled;
    _includeStartDay = schedule.includeStartDay;
    setState(() {});
  }

  Future<void> _pickDate({required bool isStart}) async {
    final initialDate = isStart
        ? (_startDate ?? DateTime.now())
        : (_endDate ?? DateTime.now());

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked == null) {
      return;
    }

    setState(() {
      if (isStart) {
        _startDate = picked;
        _startController.text = _dateFormat.format(picked);
      } else {
        _endDate = picked;
        _endController.text = _dateFormat.format(picked);
      }
    });
  }

  Future<void> _saveSchedule() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_startDate == null || _endDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select start and end dates.')),
      );
      return;
    }

    if (_endDate!.isBefore(_startDate!)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('End date must be after start date.')),
      );
      return;
    }

    final campDays = int.parse(_campController.text.trim());
    final homeDays = int.parse(_homeController.text.trim());

    await widget.controller.updateSchedule(
      startDate: _startDate!,
      endDate: _endDate!,
      campDays: campDays,
      homeDays: homeDays,
      notificationsEnabled: _notificationsEnabled,
      includeStartDay: _includeStartDay,
    );

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Schedule saved.')));
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        if (widget.controller.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return ResponsiveLayout(
          mobile: _buildScaffold(context, isWide: false),
          tablet: _buildScaffold(context, isWide: true),
          desktop: _buildScaffold(context, isWide: true),
          largeDesktop: _buildScaffold(context, isWide: true),
        );
      },
    );
  }

  Scaffold _buildScaffold(BuildContext context, {required bool isWide}) {
    return Scaffold(
      appBar: AppBar(title: const Text('Military Service Counter')),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.s(context)),
          child: isWide
              ? _buildWideLayout(context)
              : _buildNarrowLayout(context),
        ),
      ),
    );
  }

  Widget _buildWideLayout(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 5,
          child: SingleChildScrollView(child: _buildFormSection(context)),
        ),
        SizedBox(width: 16.s(context)),
        Expanded(flex: 6, child: _buildCalendarSection(context)),
      ],
    );
  }

  Widget _buildNarrowLayout(BuildContext context) {
    return ListView(
      children: [
        _buildFormSection(context),
        SizedBox(height: 16.s(context)),
        _buildCalendarSection(context),
      ],
    );
  }

  Widget _buildFormSection(BuildContext context) {
    final schedule = widget.controller.schedule;
    final remaining = widget.controller.remainingFrom(DateTime.now());
    final stats = widget.controller.stats;

    return Column(
      children: [
        SectionCard(
          title: 'Schedule Setup',
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildDateField(
                  label: 'Start Date',
                  controller: _startController,
                  onTap: () => _pickDate(isStart: true),
                ),
                SizedBox(height: 12.s(context)),
                _buildDateField(
                  label: 'End Date',
                  controller: _endController,
                  onTap: () => _pickDate(isStart: false),
                ),
                SizedBox(height: 12.s(context)),
                Row(
                  children: [
                    Expanded(
                      child: _buildNumberField(
                        label: 'Camp Days',
                        controller: _campController,
                      ),
                    ),
                    SizedBox(width: 12.s(context)),
                    Expanded(
                      child: _buildNumberField(
                        label: 'Home Days',
                        controller: _homeController,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.s(context)),
                SwitchListTile.adaptive(
                  value: _notificationsEnabled,
                  onChanged: (value) {
                    setState(() => _notificationsEnabled = value);
                    if (schedule != null) {
                      widget.controller.toggleNotifications(value);
                    }
                  },
                  title: const Text('Support notifications'),
                  contentPadding: EdgeInsets.zero,
                ),
                SwitchListTile.adaptive(
                  value: _includeStartDay,
                  onChanged: (value) {
                    setState(() => _includeStartDay = value);
                  },
                  title: const Text('Include start day in count'),
                  subtitle: Text(
                    _includeStartDay
                        ? 'First day counts as day 1'
                        : 'First day starts next day',
                    style: TextStyle(fontSize: 12.f(context)),
                  ),
                  contentPadding: EdgeInsets.zero,
                ),
                SizedBox(height: 12.s(context)),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _saveSchedule,
                        icon: const Icon(Icons.save),
                        label: const Text('Save schedule'),
                      ),
                    ),
                    SizedBox(width: 12.s(context)),
                    OutlinedButton.icon(
                      onPressed: schedule == null
                          ? null
                          : () => widget.controller.clearSchedule(),
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Clear'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 16.s(context)),
        SectionCard(
          title: 'Progress',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildInfoRow(
                context,
                label: 'Total scheduled days',
                value: '${stats.totalDays}',
              ),
              _buildInfoRow(
                context,
                label: 'Camp days',
                value: '${stats.campDays}',
              ),
              _buildInfoRow(
                context,
                label: 'Home days',
                value: '${stats.homeDays}',
              ),
              SizedBox(height: 8.s(context)),
              _buildInfoRow(
                context,
                label: 'Days left',
                value: '${remaining.daysOnly}',
              ),
              _buildInfoRow(
                context,
                label: 'Months + days left',
                value: AppLocalizations.of(
                  context,
                ).monthsDaysFormat(remaining.months, remaining.days),
              ),
              _buildInfoRow(
                context,
                label: 'Years + months + days left',
                value: AppLocalizations.of(context).yearsMonthsDaysFormat(
                  remaining.years,
                  remaining.months,
                  remaining.days,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCalendarSection(BuildContext context) {
    final schedule = widget.controller.schedule;
    final today = DateTime.now();
    final firstDay =
        schedule?.startDate ?? today.subtract(const Duration(days: 365));
    final lastDay = schedule?.endDate ?? today.add(const Duration(days: 365));

    // Ensure focusedDay is within the valid range
    if (_focusedDay.isBefore(firstDay)) {
      _focusedDay = firstDay;
    } else if (_focusedDay.isAfter(lastDay)) {
      _focusedDay = lastDay;
    }

    return SectionCard(
      title: 'Service Calendar',
      child: Column(
        children: [
          _buildLegend(context),
          SizedBox(height: 12.s(context)),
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
            calendarStyle: CalendarStyle(
              todayDecoration: BoxDecoration(
                color: Colors.blue.shade200,
                shape: BoxShape.circle,
              ),
              selectedDecoration: BoxDecoration(
                color: Colors.blue.shade700,
                shape: BoxShape.circle,
              ),
              outsideDaysVisible: false,
            ),
            calendarBuilders: CalendarBuilders(
              defaultBuilder: (context, day, _) => _buildDayCell(day),
              todayBuilder: (context, day, _) =>
                  _buildDayCell(day, isToday: true),
              selectedBuilder: (context, day, _) =>
                  _buildDayCell(day, isSelected: true),
            ),
          ),
          if (_selectedDay != null)
            Padding(
              padding: EdgeInsets.only(top: 12.s(context)),
              child: _buildSelectedDayInfo(context, _selectedDay!),
            ),
        ],
      ),
    );
  }

  Widget _buildDayCell(
    DateTime day, {
    bool isToday = false,
    bool isSelected = false,
  }) {
    final type = widget.controller.dayTypeFor(day);
    Color? background;

    if (type == DutyDayType.camp) {
      background = Colors.red.shade300;
    } else if (type == DutyDayType.home) {
      background = Colors.green.shade300;
    }

    if (isSelected) {
      background = Colors.blue.shade600;
    } else if (isToday && background == null) {
      background = Colors.blue.shade200;
    }

    return Container(
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Text(
        '${day.day}',
        style: TextStyle(
          color: background != null ? Colors.white : Colors.black87,
          fontSize: 12.f(context),
        ),
      ),
    );
  }

  Widget _buildSelectedDayInfo(BuildContext context, DateTime day) {
    final type = widget.controller.dayTypeFor(day);
    final text = type == null
        ? 'No schedule data for this date.'
        : type == DutyDayType.camp
        ? 'Camp day'
        : 'Home day';

    return Row(
      children: [
        Icon(Icons.info_outline, size: 20.ic(context)),
        SizedBox(width: 8.s(context)),
        Text(
          '${_dateFormat.format(day)} • $text',
          style: TextStyle(fontSize: 14.f(context)),
        ),
      ],
    );
  }

  Widget _buildLegend(BuildContext context) {
    return Wrap(
      spacing: 12.s(context),
      runSpacing: 8.s(context),
      children: [
        _legendItem(context, color: Colors.red.shade300, label: 'Camp'),
        _legendItem(context, color: Colors.green.shade300, label: 'Home'),
        _legendItem(context, color: Colors.blue.shade200, label: 'Today'),
      ],
    );
  }

  Widget _legendItem(
    BuildContext context, {
    required Color color,
    required String label,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12.w(context),
          height: 12.w(context),
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        SizedBox(width: 6.s(context)),
        Text(label, style: TextStyle(fontSize: 13.f(context))),
      ],
    );
  }

  Widget _buildDateField({
    required String label,
    required TextEditingController controller,
    required VoidCallback onTap,
  }) {
    return TextFormField(
      controller: controller,
      readOnly: true,
      onTap: onTap,
      decoration: InputDecoration(
        labelText: label,
        suffixIcon: const Icon(Icons.calendar_today),
        border: const OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Select $label';
        }
        return null;
      },
    );
  }

  Widget _buildNumberField({
    required String label,
    required TextEditingController controller,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Enter $label';
        }
        final parsed = int.tryParse(value);
        if (parsed == null || parsed <= 0) {
          return 'Invalid $label';
        }
        return null;
      },
    );
  }

  Widget _buildInfoRow(
    BuildContext context, {
    required String label,
    required String value,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.s(context)),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13.f(context),
                color: Colors.grey[700],
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14.f(context),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
