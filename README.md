# Recheck

<p align="center">
  <img src="assets/icon/app_icon.png" alt="Recheck Logo" width="120"/>
</p>

A personal finance management app built with Flutter for tracking expenses and managing subscriptions.

## Screenshots

<p align="center">
  <img src="screenshots/home.png" alt="Home" width="250"/>
  <img src="screenshots/expenses.png" alt="Expenses" width="250"/>
  <img src="screenshots/stats.png" alt="Statistics" width="250"/>
</p>

## Features

- **Expense Tracking**: Record and categorize your daily expenses
- **Subscription Management**: Track recurring subscriptions and their renewal dates
- **Statistics & Insights**: Visualize your spending patterns with interactive charts
- **Local Storage**: All data stored locally using Hive for fast, offline access
- **Dark Mode**: Support for both light and dark themes
- **Indonesian Localization**: Formatted dates and currency in Indonesian locale

## Tech Stack

- **Flutter**: Cross-platform mobile framework
- **Hive**: Lightweight and fast NoSQL database for local storage
- **FL Chart**: Beautiful and responsive charts for data visualization
- **RxDart**: Reactive programming for state management
- **Build Runner**: Code generation for Hive adapters

## Project Structure

```
lib/
├── features/           # Feature-based modules
│   ├── expense/       # Expense tracking feature
│   ├── home/          # Home dashboard
│   ├── insight/       # Statistics and insights
│   └── subscription/  # Subscription management
├── models/            # Data models
├── services/          # Business logic services
├── widgets/           # Reusable widgets
├── theme/             # App theming
├── utils/             # Helper utilities
└── hive/              # Hive database configuration
```

## Getting Started

### Prerequisites

- Flutter SDK (>= 3.10.4)
- Dart SDK (>= 3.10.4)

### Installation

1. Clone the repository:

```bash
git clone <repository-url>
cd recheck
```

2. Install dependencies:

```bash
flutter pub get
```

3. Generate Hive adapters:

```bash
dart run build_runner build --delete-conflicting-outputs
```

4. Run the app:

```bash
flutter run
```

## Build

### Android

```bash
flutter build apk --release
```

### iOS

```bash
flutter build ios --release
```

## Dependencies

- **hive_ce**: ^2.18.0 - Local database
- **hive_ce_flutter**: ^2.3.4 - Flutter integration for Hive
- **fl_chart**: ^1.1.1 - Chart library
- **intl**: ^0.20.2 - Internationalization
- **rxdart**: ^0.28.0 - Reactive extensions
- **uuid**: ^4.5.2 - Unique ID generation
- **currency_text_input_formatter**: ^2.3.0 - Currency formatting
- **grouped_list**: ^6.0.0 - Grouped list views

## License

This project is a personal finance management application.
