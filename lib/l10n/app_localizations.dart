import 'package:flutter/material.dart';

/// Localization class for managing app translations
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('en', ''), // English
    Locale('ar', ''), // Arabic
  ];

  // Common
  String get appTitle => _localizedValues[locale.languageCode]!['app_title']!;
  String get loading => _localizedValues[locale.languageCode]!['loading']!;
  String get cancel => _localizedValues[locale.languageCode]!['cancel']!;
  String get confirm => _localizedValues[locale.languageCode]!['confirm']!;
  String get save => _localizedValues[locale.languageCode]!['save']!;
  String get delete => _localizedValues[locale.languageCode]!['delete']!;
  String get clear => _localizedValues[locale.languageCode]!['clear']!;

  // Navigation
  String get navOverview =>
      _localizedValues[locale.languageCode]!['nav_overview']!;
  String get navCalendar =>
      _localizedValues[locale.languageCode]!['nav_calendar']!;
  String get navStats => _localizedValues[locale.languageCode]!['nav_stats']!;
  String get navSetup => _localizedValues[locale.languageCode]!['nav_setup']!;

  // Dashboard
  String get operationalDashboard =>
      _localizedValues[locale.languageCode]!['operational_dashboard']!;
  String get timeToCompletion =>
      _localizedValues[locale.languageCode]!['time_to_completion']!;
  String get ets => _localizedValues[locale.languageCode]!['ets']!;
  String get days => _localizedValues[locale.languageCode]!['days']!;
  String get standardFormat =>
      _localizedValues[locale.languageCode]!['standard_format']!;
  String get militaryFormat =>
      _localizedValues[locale.languageCode]!['military_format']!;
  String get serviceCompletion =>
      _localizedValues[locale.languageCode]!['service_completion']!;
  String get daysServed =>
      _localizedValues[locale.languageCode]!['days_served']!;
  String get enlisted => _localizedValues[locale.languageCode]!['enlisted']!;
  String get soldierWord =>
      _localizedValues[locale.languageCode]!['soldier_word']!;
  String get dailyBriefing =>
      _localizedValues[locale.languageCode]!['daily_briefing']!;
  String get maintainStandard =>
      _localizedValues[locale.languageCode]!['maintain_standard']!;
  String get acknowledge =>
      _localizedValues[locale.languageCode]!['acknowledge']!;
  String get archive => _localizedValues[locale.languageCode]!['archive']!;
  String get currentRotation =>
      _localizedValues[locale.languageCode]!['current_rotation']!;
  String get campDays => _localizedValues[locale.languageCode]!['camp_days']!;
  String get homeDays => _localizedValues[locale.languageCode]!['home_days']!;
  String get strongSoldier =>
      _localizedValues[locale.languageCode]!['strong_soldier']!;
  String get na => _localizedValues[locale.languageCode]!['na']!;
  String get starting => _localizedValues[locale.languageCode]!['starting']!;
  String get campDay => _localizedValues[locale.languageCode]!['camp_day']!;
  String get homeDay => _localizedValues[locale.languageCode]!['home_day']!;
  String get camp => _localizedValues[locale.languageCode]!['camp']!;
  String get home => _localizedValues[locale.languageCode]!['home']!;
  // Setup Screen
  String get serviceSetup =>
      _localizedValues[locale.languageCode]!['service_setup']!;
  String get initializeService =>
      _localizedValues[locale.languageCode]!['initialize_service']!;
  String get onboardingDescription =>
      _localizedValues[locale.languageCode]!['onboarding_description']!;
  String get serviceDates =>
      _localizedValues[locale.languageCode]!['service_dates']!;
  String get startDate => _localizedValues[locale.languageCode]!['start_date']!;
  String get dischargeDate =>
      _localizedValues[locale.languageCode]!['discharge_date']!;
  String get rotationCycle =>
      _localizedValues[locale.languageCode]!['rotation_cycle']!;
  String get daysAtCamp =>
      _localizedValues[locale.languageCode]!['days_at_camp']!;
  String get daysAtHome =>
      _localizedValues[locale.languageCode]!['days_at_home']!;
  String get onDutyRotation =>
      _localizedValues[locale.languageCode]!['on_duty_rotation']!;
  String get leaveRotation =>
      _localizedValues[locale.languageCode]!['leave_rotation']!;
  String get options => _localizedValues[locale.languageCode]!['options']!;
  String get includeStartDay =>
      _localizedValues[locale.languageCode]!['include_start_day']!;
  String get firstDayCountsAsDay1 =>
      _localizedValues[locale.languageCode]!['first_day_counts']!;
  String get countStartsNextDay =>
      _localizedValues[locale.languageCode]!['count_starts_next']!;
  String get startTracking =>
      _localizedValues[locale.languageCode]!['start_tracking']!;
  String get updateSchedule =>
      _localizedValues[locale.languageCode]!['update_schedule']!;
  String get clearSchedule =>
      _localizedValues[locale.languageCode]!['clear_schedule']!;
  String get clearScheduleConfirm =>
      _localizedValues[locale.languageCode]!['clear_schedule_confirm']!;
  String get notSelected =>
      _localizedValues[locale.languageCode]!['not_selected']!;
  String get selectBothDates =>
      _localizedValues[locale.languageCode]!['select_both_dates']!;
  String get endDateAfterStart =>
      _localizedValues[locale.languageCode]!['end_date_after_start']!;
  String get scheduleConfigured =>
      _localizedValues[locale.languageCode]!['schedule_configured']!;
  String get noScheduleConfigured =>
      _localizedValues[locale.languageCode]!['no_schedule_configured']!;
  String get language => _localizedValues[locale.languageCode]!['language']!;
  String get selectLanguage =>
      _localizedValues[locale.languageCode]!['select_language']!;
  String get english => _localizedValues[locale.languageCode]!['english']!;
  String get arabic => _localizedValues[locale.languageCode]!['arabic']!;

  // Calendar Screen
  String get serviceCalendar =>
      _localizedValues[locale.languageCode]!['service_calendar']!;
  String get nextLeaveIn =>
      _localizedValues[locale.languageCode]!['next_leave_in']!;
  String get rotationLegend =>
      _localizedValues[locale.languageCode]!['rotation_legend']!;
  String get atCamp => _localizedValues[locale.languageCode]!['at_camp']!;
  String get atHome => _localizedValues[locale.languageCode]!['at_home']!;
  String get duty => _localizedValues[locale.languageCode]!['duty']!;
  String get leave => _localizedValues[locale.languageCode]!['leave']!;
  String get today => _localizedValues[locale.languageCode]!['today']!;
  String get noRotationData =>
      _localizedValues[locale.languageCode]!['no_rotation_data']!;

  // Statistics Screen
  String get serviceStatistics =>
      _localizedValues[locale.languageCode]!['service_statistics']!;
  String get missionProgress =>
      _localizedValues[locale.languageCode]!['mission_progress']!;
  String get activeDeployment =>
      _localizedValues[locale.languageCode]!['active_deployment']!;
  String get complete => _localizedValues[locale.languageCode]!['complete']!;
  String get timeServed =>
      _localizedValues[locale.languageCode]!['time_served']!;
  String get remaining => _localizedValues[locale.languageCode]!['remaining']!;

  // Duration formats
  String get totalDuration =>
      _localizedValues[locale.languageCode]!['total_duration']!;
  String get weeks => _localizedValues[locale.languageCode]!['weeks']!;
  String get months => _localizedValues[locale.languageCode]!['months']!;
  String get years => _localizedValues[locale.languageCode]!['years']!;

  // Format helpers
  String _toArabicNumerals(String input) {
    const western = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];

    String result = input;
    for (int i = 0; i < western.length; i++) {
      result = result.replaceAll(western[i], arabic[i]);
    }
    return result;
  }

  String daysCount(int count) {
    if (locale.languageCode == 'ar') {
      return '${_toArabicNumerals(count.toString())} يوم';
    }
    return '$count Days';
  }

  String weeksCount(int count) {
    if (locale.languageCode == 'ar') {
      return '${_toArabicNumerals(count.toString())} أسبوع';
    }
    return '$count weeks';
  }

  String totalDurationText(int days, int weeks) {
    if (locale.languageCode == 'ar') {
      return 'المدة الإجمالية: ${_toArabicNumerals(days.toString())} يوم (${_toArabicNumerals(weeks.toString())} أسبوع)';
    }
    return 'Total Duration: $days days ($weeks weeks)';
  }

  String monthsDaysFormat(int months, int days) {
    if (locale.languageCode == 'ar') {
      return '${_toArabicNumerals(months.toString())} شهر، ${_toArabicNumerals(days.toString())} يوم';
    } else {
      return '$months months, $days days';
    }
  }

  String yearsMonthsDaysFormat(int years, int months, int days) {
    if (locale.languageCode == 'ar') {
      return '${_toArabicNumerals(years.toString())} سنة، ${_toArabicNumerals(months.toString())} شهر، ${_toArabicNumerals(days.toString())} يوم';
    } else {
      return '$years years, $months months, $days days';
    }
  }

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_title': 'Military Service Counter',
      'loading': 'Initializing Service Tracker...',
      'cancel': 'Cancel',
      'confirm': 'Confirm',
      'save': 'Save',
      'delete': 'Delete',
      'clear': 'Clear',

      // Navigation
      'nav_overview': 'Overview',
      'nav_calendar': 'Calendar',
      'nav_stats': 'Stats',
      'nav_setup': 'Setup',

      // Dashboard
      'operational_dashboard': 'OPERATIONAL DASHBOARD',
      'time_to_completion': 'TIME TO COMPLETION (ETS)',
      'ets': 'ETS',
      'days': 'DAYS',
      'standard_format': 'STANDARD FORMAT',
      'military_format': 'MILITARY FORMAT',
      'service_completion': 'SERVICE COMPLETION',
      'days_served': 'days served',
      'enlisted': 'ENLISTED',
      'soldier_word': 'SOLDIER\'S WORD',
      'daily_briefing': 'DAILY BRIEFING',
      'maintain_standard': 'Maintain the Standard',
      'acknowledge': 'ACKNOWLEDGE',
      'archive': 'ARCHIVE',
      'current_rotation': 'CURRENT ROTATION',
      'camp_days': 'Camp Days',
      'home_days': 'Home Days',
      'strong_soldier': 'Strong Soldier',
      'na': 'N/A',
      'starting': 'Starting',
      'camp_day': 'Camp day',
      'home_day': 'Home day',
      'camp': 'Camp',
      'home': 'Home',

      // Setup Screen
      'service_setup': 'Service Setup',
      'initialize_service': 'Initialize Your Service',
      'onboarding_description':
          'Enter your assignment details to start your\nprecision rotation countdown and morale tracker.',
      'service_dates': 'SERVICE DATES',
      'start_date': 'PIN START DATE',
      'discharge_date': 'DISCHARGE DATE',
      'rotation_cycle': 'ROTATION CYCLE',
      'days_at_camp': 'Days at Camp',
      'days_at_home': 'Days at Home',
      'on_duty_rotation': 'On-duty rotation',
      'leave_rotation': 'Leave rotation',
      'options': 'OPTIONS',
      'include_start_day': 'Include start day in count',
      'first_day_counts': 'First day counts as day 1',
      'count_starts_next': 'Count starts next day',
      'start_tracking': 'START TRACKING',
      'update_schedule': 'UPDATE SCHEDULE',
      'clear_schedule': 'Clear Schedule?',
      'clear_schedule_confirm': 'This will remove all your service data.',
      'not_selected': 'Not selected',
      'select_both_dates': 'Please select both dates',
      'end_date_after_start': 'End date must be after start date',
      'schedule_configured': 'Schedule configured successfully!',
      'no_schedule_configured': 'No schedule configured',
      'language': 'Language',
      'select_language': 'Select your preferred language',
      'english': 'English',
      'arabic': 'العربية',

      // Calendar Screen
      'service_calendar': 'Service Calendar',
      'next_leave_in': 'NEXT LEAVE IN',
      'rotation_legend': 'ROTATION LEGEND',
      'at_camp': 'At Camp (Duty)',
      'at_home': 'At Home (Leave)',
      'duty': 'Duty',
      'leave': 'Leave',
      'today': 'TODAY',
      'no_rotation_data': 'No rotation data',

      // Statistics Screen
      'service_statistics': 'Service Statistics',
      'mission_progress': 'MISSION PROGRESS',
      'active_deployment': 'Active Deployment',
      'complete': 'Complete',
      'time_served': 'TIME SERVED',
      'remaining': 'REMAINING',

      // Duration
      'total_duration': 'Total Duration',
      'weeks': 'weeks',
      'months': 'months',
      'years': 'years',
    },
    'ar': {
      'app_title': 'عداد الجيش',
      'loading': 'بنجّهز العداد...',
      'cancel': 'إلغاء',
      'confirm': 'تأكيد',
      'save': 'حفظ',
      'delete': 'حذف',
      'clear': 'مسح',

      // Navigation
      'nav_overview': 'الرئيسية',
      'nav_calendar': 'التقويم',
      'nav_stats': 'الإحصائيات',
      'nav_setup': 'الإعدادات',

      // Dashboard
      'operational_dashboard': 'لوحة التحكم',
      'time_to_completion': 'فاض قد إيه على الخلاص',
      'ets': 'يوم الخروج',
      'days': 'يوم',
      'standard_format': 'العادي',
      'military_format': 'بالتفصيل',
      'service_completion': 'نسبة اللي خلصته',
      'days_served': 'يوم عدى',
      'enlisted': 'دخلت الجيش',
      'soldier_word': 'كلمة ليك',
      'daily_briefing': 'رسالة النهارده',
      'maintain_standard': 'خليك ثابت',
      'acknowledge': 'تمام',
      'archive': 'الأرشيف',
      'current_rotation': 'الدورة الحالية',
      'camp_days': 'أيام المعسكر',
      'home_days': 'أيام الإجازة',
      'strong_soldier': 'شد حيلك يا بطل',
      'na': 'مفيش',
      'starting': 'هيبدأ في',
      'camp_day': 'يوم معسكر',
      'home_day': 'يوم إجازة',
      'camp': 'معسكر',
      'home': 'بيت',

      // Setup Screen
      'service_setup': 'إعداد العداد',
      'initialize_service': 'ابدأ تسجيل خدمتك',
      'onboarding_description':
          'اكتب تفاصيل خدمتك عشان تبدأ تعد الأيام\nاللي باقيالك وتتابع حالتك النفسية.',
      'service_dates': 'تواريخ الخدمة',
      'start_date': 'تاريخ البداية',
      'discharge_date': 'تاريخ الخروج',
      'rotation_cycle': 'نظام الراحة',
      'days_at_camp': 'كام يوم معسكر',
      'days_at_home': 'كام يوم إجازة',
      'on_duty_rotation': 'نظام الواجب',
      'leave_rotation': 'نظام الإجازة',
      'options': 'اختيارات',
      'include_start_day': 'احسب يوم البداية',
      'first_day_counts': 'أول يوم يتحسب يوم 1',
      'count_starts_next': 'العد يبدأ من تاني يوم',
      'start_tracking': 'ابدأ العد',
      'update_schedule': 'حدّث الجدول',
      'clear_schedule': 'تمسح الجدول؟',
      'clear_schedule_confirm': 'هتمسح كل بيانات خدمتك.',
      'not_selected': 'مش متحدد',
      'select_both_dates': 'اختار التاريخين',
      'end_date_after_start': 'تاريخ الخروج لازم يكون بعد البداية',
      'schedule_configured': 'اتسجلت تمام 👌',
      'no_schedule_configured': 'لسه ما سجلتش خدمتك',
      'language': 'اللغة',
      'select_language': 'اختار اللغة',
      'english': 'English',
      'arabic': 'مصري',

      // Calendar Screen
      'service_calendar': 'تقويم خدمتك',
      'next_leave_in': 'الإجازة الجاية بعد',
      'rotation_legend': 'توضيح الألوان',
      'at_camp': 'في المعسكر',
      'at_home': 'إجازة',
      'duty': 'واجب',
      'leave': 'إجازة',
      'today': 'النهارده',
      'no_rotation_data': 'مفيش بيانات',

      // Statistics Screen
      'service_statistics': 'إحصائياتك',
      'mission_progress': 'قد إيه خلصت',
      'active_deployment': 'خدمة شغالة',
      'complete': 'خلصت',
      'time_served': 'اللي عدى',
      'remaining': 'اللي فاض',

      // Duration
      'total_duration': 'مدة الخدمة كلها',
      'weeks': 'أسبوع',
      'months': 'شهر',
      'years': 'سنة',
    },
  };
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ar'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
