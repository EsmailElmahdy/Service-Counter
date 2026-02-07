import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'data/repositories/schedule_repository.dart';
import 'l10n/app_localizations.dart';
import 'logic/schedule_controller.dart';
import 'presentation/screens/main_navigation_screen.dart';
import 'presentation/theme/app_theme.dart';
import 'services/locale_service.dart';
import 'services/notification_service.dart';

void main() {
  runApp(const MilitaryCounterApp());
}

class MilitaryCounterApp extends StatefulWidget {
  const MilitaryCounterApp({super.key});

  @override
  State<MilitaryCounterApp> createState() => _MilitaryCounterAppState();
}

class _MilitaryCounterAppState extends State<MilitaryCounterApp> {
  late final ScheduleController _controller;
  late final Future<void> _initFuture;
  Locale _locale = const Locale('en', '');

  @override
  void initState() {
    super.initState();
    _controller = ScheduleController(
      repository: ScheduleRepository(),
      notificationService: NotificationService(),
    );
    _initFuture = _initialize();
  }

  Future<void> _initialize() async {
    // Load saved locale
    final savedLocale = await LocaleService.getSavedLocale();
    if (savedLocale != null && mounted) {
      setState(() {
        _locale = Locale(savedLocale, '');
      });
    }
    // Initialize controller
    await _controller.initialize();
  }

  void changeLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
    LocaleService.saveLocale(locale.languageCode);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Service Countdown',
      theme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      locale: _locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: FutureBuilder<void>(
        future: _initFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return Scaffold(
              backgroundColor: AppTheme.darkTheme.scaffoldBackgroundColor,
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/logo.png',
                      width: 120,
                      height: 120,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Service Countdown',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const CircularProgressIndicator(),
                    const SizedBox(height: 16),
                    const Text(
                      'Initializing Service Tracker...',
                      style: TextStyle(color: Colors.white54),
                    ),
                  ],
                ),
              ),
            );
          }
          return MainNavigationScreen(
            controller: _controller,
            onLocaleChange: changeLocale,
          );
        },
      ),
    );
  }
}
