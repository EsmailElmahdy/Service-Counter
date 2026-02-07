# Military Service Counter

A comprehensive Flutter application designed to help military personnel track their service duration, rotations, and important milestones throughout their military service period.

## Overview

Military Service Counter is a full-featured mobile application that provides military personnel with an intuitive interface to monitor their service progress. The app offers real-time tracking of service duration, rotation schedules, and countdown timers to service completion dates.

## Features

### Core Functionality
- **Real-Time Service Tracking**: Monitor elapsed service time with precise calculations down to the second
- **Rotation Management**: Track rotation schedules and milestones throughout your service period
- **Calendar Integration**: Visualize your service timeline with an interactive calendar interface
- **Statistics & Analytics**: Detailed breakdowns of service completion percentages and time remaining

### Additional Features
- **Multi-Language Support**:Arabic and English Supported Language 
- **Push Notifications**: Customizable reminders for important events and milestones
- **Responsive Design**: Optimized UI for various screen sizes and orientations
- **Offline Capability**: Full functionality without internet connection

## Technology Stack

- **Framework**: Flutter 3.10.7+
- **Language**: Dart
- **Local Storage**: SharedPreferences for data persistence
- **Notifications**: Flutter Local Notifications
- **Calendar**: TableCalendar for schedule visualization
- **Internationalization**: Flutter built-in l10n support

## Project Structure

```
lib/
├── data/           # Data layer - repositories and models
├── l10n/           # Localization files
├── logic/          # Business logic and controllers
├── presentation/   # UI layer - screens, widgets, and themes
├── services/       # Platform services (notifications, locale)
└── main.dart       # Application entry point
```

## Getting Started

### Prerequisites

- Flutter SDK (3.10.7 or higher)
- Dart SDK (compatible with Flutter version)
- Android Studio / VS Code with Flutter extensions
- Android SDK for Android development

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd military_counter
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the application:
```bash
flutter run
```

## Dependencies

Key dependencies include:
- `flutter_localizations` - Internationalization support
- `table_calendar` - Calendar widget for schedule visualization
- `shared_preferences` - Local data persistence
- `flutter_local_notifications` - Push notification support
- `responsive_x_toolkit` - Responsive UI components
- `timezone` - Timezone handling for accurate time calculations

For a complete list of dependencies, see [pubspec.yaml](pubspec.yaml).



