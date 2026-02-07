import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/duty_schedule.dart';

class ScheduleRepository {
  static const _scheduleKey = 'duty_schedule';

  Future<DutySchedule?> loadSchedule() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_scheduleKey);
    if (raw == null || raw.isEmpty) {
      return null;
    }
    final jsonMap = jsonDecode(raw) as Map<String, dynamic>;
    return DutySchedule.fromJson(jsonMap);
  }

  Future<void> saveSchedule(DutySchedule schedule) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = jsonEncode(schedule.toJson());
    await prefs.setString(_scheduleKey, raw);
  }

  Future<void> clearSchedule() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_scheduleKey);
  }
}
