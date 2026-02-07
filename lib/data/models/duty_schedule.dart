class DutySchedule {
  const DutySchedule({
    required this.startDate,
    required this.endDate,
    required this.campDays,
    required this.homeDays,
    required this.notificationsEnabled,
    required this.includeStartDay,
  });

  final DateTime startDate;
  final DateTime endDate;
  final int campDays;
  final int homeDays;
  final bool notificationsEnabled;
  final bool includeStartDay;

  DutySchedule copyWith({
    DateTime? startDate,
    DateTime? endDate,
    int? campDays,
    int? homeDays,
    bool? notificationsEnabled,
    bool? includeStartDay,
  }) {
    return DutySchedule(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      campDays: campDays ?? this.campDays,
      homeDays: homeDays ?? this.homeDays,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      includeStartDay: includeStartDay ?? this.includeStartDay,
    );
  }

  Map<String, dynamic> toJson() => {
    'startDate': startDate.toIso8601String(),
    'endDate': endDate.toIso8601String(),
    'campDays': campDays,
    'homeDays': homeDays,
    'notificationsEnabled': notificationsEnabled,
    'includeStartDay': includeStartDay,
  };

  factory DutySchedule.fromJson(Map<String, dynamic> json) {
    return DutySchedule(
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      campDays: json['campDays'] as int,
      homeDays: json['homeDays'] as int,
      notificationsEnabled: (json['notificationsEnabled'] as bool?) ?? true,
      includeStartDay: (json['includeStartDay'] as bool?) ?? true,
    );
  }
}
