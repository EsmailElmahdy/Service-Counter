import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) {
      return;
    }

    if (kIsWeb) {
      _initialized = true;
      return;
    }

    tz.initializeTimeZones();
    try {
      final timeZoneName = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(timeZoneName.toString()));
    } catch (_) {
      tz.setLocalLocation(tz.getLocation('UTC'));
    }

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();
    const settings = InitializationSettings(android: android, iOS: ios);

    await _plugin.initialize(settings: settings);

    final androidPlugin = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await androidPlugin?.requestNotificationsPermission();

    _initialized = true;
  }

  Future<void> cancelAll() async {
    if (kIsWeb) {
      return;
    }
    await _plugin.cancelAll();
  }

  Future<void> scheduleSupportNotifications({
    required DateTime startDate,
    required DateTime endDate,
    required List<String> messages,
  }) async {
    if (kIsWeb) {
      return;
    }

    await cancelAll();

    if (messages.isEmpty) {
      return;
    }

    final now = tz.TZDateTime.now(tz.local);
    var date = DateTime(startDate.year, startDate.month, startDate.day);
    final lastDate = DateTime(
      endDate.year,
      endDate.month,
      endDate.day,
    ).add(const Duration(days: 1));

    var notificationId = 1000;
    final random = Random();

    while (date.isBefore(lastDate)) {
      final scheduled = tz.TZDateTime(
        tz.local,
        date.year,
        date.month,
        date.day,
        9,
      );

      if (scheduled.isAfter(now)) {
        final message = messages[random.nextInt(messages.length)];
        await _plugin.zonedSchedule(
          id: notificationId++,
          title: 'Keep going 💪',
          body: message,
          scheduledDate: scheduled,
          notificationDetails: const NotificationDetails(
            android: AndroidNotificationDetails(
              'support_channel',
              'Support Notifications',
              channelDescription: 'Daily encouragement messages',
              importance: Importance.high,
              priority: Priority.high,
            ),
            iOS: DarwinNotificationDetails(),
          ),
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          payload: 'support',
        );
      }

      date = date.add(const Duration(days: 1));
    }
  }

  @visibleForTesting
  FlutterLocalNotificationsPlugin get plugin => _plugin;
}
