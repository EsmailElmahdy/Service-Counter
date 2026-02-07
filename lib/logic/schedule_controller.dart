import 'package:flutter/foundation.dart';

import '../data/models/duty_day_type.dart';
import '../data/models/duty_schedule.dart';
import '../data/repositories/schedule_repository.dart';
import '../services/notification_service.dart';

class RemainingTime {
  const RemainingTime({
    required this.daysOnly,
    required this.months,
    required this.days,
    required this.years,
  });

  final int daysOnly;
  final int months;
  final int days;
  final int years;
}

class ScheduleStats {
  const ScheduleStats({
    required this.totalDays,
    required this.campDays,
    required this.homeDays,
  });

  final int totalDays;
  final int campDays;
  final int homeDays;
}

class ScheduleController extends ChangeNotifier {
  ScheduleController({
    required ScheduleRepository repository,
    required NotificationService notificationService,
  }) : _repository = repository,
       _notificationService = notificationService;

  final ScheduleRepository _repository;
  final NotificationService _notificationService;

  DutySchedule? _schedule;
  bool _isLoading = true;
  Map<DateTime, DutyDayType> _dayTypes = {};
  ScheduleStats _stats = const ScheduleStats(
    totalDays: 0,
    campDays: 0,
    homeDays: 0,
  );

  DutySchedule? get schedule => _schedule;
  bool get isLoading => _isLoading;
  Map<DateTime, DutyDayType> get dayTypes => _dayTypes;
  ScheduleStats get stats => _stats;

  Future<void> initialize() async {
    await _notificationService.initialize();
    _schedule = await _repository.loadSchedule();
    if (_schedule != null) {
      _rebuildDayTypes();
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateSchedule({
    required DateTime startDate,
    required DateTime endDate,
    required int campDays,
    required int homeDays,
    required bool notificationsEnabled,
    required bool includeStartDay,
  }) async {
    _schedule = DutySchedule(
      startDate: _dateOnly(startDate),
      endDate: _dateOnly(endDate),
      campDays: campDays,
      homeDays: homeDays,
      notificationsEnabled: notificationsEnabled,
      includeStartDay: includeStartDay,
    );
    _rebuildDayTypes();
    await _repository.saveSchedule(_schedule!);

    if (notificationsEnabled) {
      await _notificationService.scheduleSupportNotifications(
        startDate: _schedule!.startDate,
        endDate: _schedule!.endDate,
        messages: _defaultMessages,
      );
    } else {
      await _notificationService.cancelAll();
    }

    notifyListeners();
  }

  Future<void> toggleNotifications(bool enabled) async {
    if (_schedule == null) {
      return;
    }

    _schedule = _schedule!.copyWith(notificationsEnabled: enabled);
    await _repository.saveSchedule(_schedule!);

    if (enabled) {
      await _notificationService.scheduleSupportNotifications(
        startDate: _schedule!.startDate,
        endDate: _schedule!.endDate,
        messages: _defaultMessages,
      );
    } else {
      await _notificationService.cancelAll();
    }

    notifyListeners();
  }

  Future<void> clearSchedule() async {
    _schedule = null;
    _dayTypes = {};
    _stats = const ScheduleStats(totalDays: 0, campDays: 0, homeDays: 0);
    await _repository.clearSchedule();
    await _notificationService.cancelAll();
    notifyListeners();
  }

  DutyDayType? dayTypeFor(DateTime date) {
    final key = _dateOnly(date);
    return _dayTypes[key];
  }

  RemainingTime remainingFrom(DateTime today) {
    if (_schedule == null) {
      return const RemainingTime(daysOnly: 0, months: 0, days: 0, years: 0);
    }

    final start = _dateOnly(today);
    final end = _schedule!.endDate;
    final scheduleStart = _schedule!.startDate;

    // If today is before the service starts, calculate from start date instead
    final effectiveStart = start.isBefore(scheduleStart)
        ? scheduleStart
        : start;

    if (effectiveStart.isAfter(end)) {
      return const RemainingTime(daysOnly: 0, months: 0, days: 0, years: 0);
    }

    final daysOnly = end.difference(effectiveStart).inDays + 1;
    final inclusiveEnd = end.add(const Duration(days: 1));
    final diff = _calculateYmd(effectiveStart, inclusiveEnd);

    return RemainingTime(
      daysOnly: daysOnly,
      months: diff.months,
      days: diff.days,
      years: diff.years,
    );
  }

  void _rebuildDayTypes() {
    final schedule = _schedule;
    if (schedule == null) {
      _dayTypes = {};
      _stats = const ScheduleStats(totalDays: 0, campDays: 0, homeDays: 0);
      return;
    }

    final map = <DateTime, DutyDayType>{};
    var date = schedule.includeStartDay
        ? schedule.startDate
        : schedule.startDate.add(const Duration(days: 1));
    final lastDate = schedule.endDate;
    var isCamp = true;
    var campCount = 0;
    var homeCount = 0;

    while (!date.isAfter(lastDate)) {
      final blockDays = isCamp ? schedule.campDays : schedule.homeDays;
      for (var i = 0; i < blockDays; i++) {
        if (date.isAfter(lastDate)) {
          break;
        }
        map[_dateOnly(date)] = isCamp ? DutyDayType.camp : DutyDayType.home;
        if (isCamp) {
          campCount++;
        } else {
          homeCount++;
        }
        date = date.add(const Duration(days: 1));
      }
      isCamp = !isCamp;
    }

    _dayTypes = map;
    _stats = ScheduleStats(
      totalDays: campCount + homeCount,
      campDays: campCount,
      homeDays: homeCount,
    );
  }

  DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  _YmdDiff _calculateYmd(DateTime start, DateTime end) {
    var years = end.year - start.year;
    var months = end.month - start.month;
    var days = end.day - start.day;

    if (days < 0) {
      final prevMonth = DateTime(end.year, end.month, 0);
      days += prevMonth.day;
      months -= 1;
    }

    if (months < 0) {
      months += 12;
      years -= 1;
    }

    if (years < 0) {
      years = 0;
      months = 0;
      days = 0;
    }

    return _YmdDiff(years: years, months: months, days: days);
  }
}

class _YmdDiff {
  const _YmdDiff({
    required this.years,
    required this.months,
    required this.days,
  });

  final int years;
  final int months;
  final int days;
}

const _defaultMessages = [
  'Every day counts — keep moving forward.',
  'You’re closer than yesterday. Stay strong.',
  'Small steps lead to big victories.',
  'Proud of your progress. You’ve got this.',
  'Stay focused — your finish line is coming.',
  'One day at a time. You’re doing great.',
];
