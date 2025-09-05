# Expense Tracker App

A beautiful and intuitive Flutter application for tracking your daily expenses with insightful analytics.

![Expense Tracker](https://img.shields.io/badge/Flutter-Expense%20Tracker-teal?style=for-the-badge&logo=flutter)
![Version](https://img.shields.io/badge/version-1.0.0-blue?style=for-the-badge)
![License](https://img.shields.io/badge/license-MIT-green?style=for-the-badge)

## 📱 Features

- **Add Expenses**: Quickly add expenses with title, amount, category, and date
- **Edit/Delete**: Modify or remove existing expenses with intuitive gestures
- **Monthly Overview**: See your total spending for the current month at a glance
- **Category Analytics**: Visual pie chart showing spending distribution by category
- **Trend Analysis**: Line chart displaying spending patterns over the last 30 days
- **Local Storage**: All data is stored locally using SQLite for privacy and offline access
- **Beautiful UI**: Material Design with a teal color scheme and intuitive navigation

## 🛠️ Technologies Used

- **Flutter** - UI framework
- **Sqflite** - Local database storage
- **Provider** - State management
- **Fl Chart** - Data visualization
- **Intl** - Date formatting and localization

## 📦 Installation

### Prerequisites
- Flutter SDK (version 3.0.0 or higher)
- Dart (version 2.17.0 or higher)
- An IDE (Android Studio, VS Code, or IntelliJ IDEA)

### Steps
1. Clone or download the project
2. Navigate to the project directory
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

## 🏗️ Project Structure

```
expense_tracker/
├── lib/
│   ├── models/
│   │   └── expense.dart          # Expense data model
│   ├── database/
│   │   └── database_helper.dart  # SQLite database operations
│   ├── providers/
│   │   └── expense_provider.dart # State management with Provider
│   ├── screens/
│   │   ├── main_screen.dart      # Bottom navigation wrapper
│   │   ├── home_screen.dart      # Expenses list and monthly summary
│   │   ├── add_edit_expense_screen.dart # Form for adding/editing expenses
│   │   └── analytics_screen.dart # Charts and analytics
│   └── main.dart                 # App entry point
├── pubspec.yaml                  # Dependencies and metadata
└── README.md
```

## 📊 Supported Categories

- 🍕 Food
- 🚗 Transport
- 🛍️ Shopping
- 💳 Bills
- 🎬 Entertainment
- 🏥 Health
- 📦 Other

## 🎨 UI Preview

### Home Screen
- Monthly spending summary card
- List of all expenses sorted by date (newest first)
- Swipe or long-press to delete expenses
- Tap to edit expenses
- Floating action button to add new expenses

### Analytics Screen
- **Categories Tab**: Pie chart visualization of spending by category
- **Trends Tab**: Line chart showing spending patterns over the last 30 days

## 🔧 Customization

### Adding New Categories
To add new expense categories, modify the `categories` list in `expense_provider.dart`:

```dart
final List<String> categories = [
  'Food',
  'Transport',
  'Shopping',
  'Bills',
  'Entertainment',
  'Health',
  'Other',
  'Your New Category', // Add your category here
];
```

### Changing Color Theme
The app uses a teal color scheme. To change it, modify the primary color in `main.dart`:

```dart
theme: ThemeData(
  primarySwatch: Colors.blue, // Change to your preferred color
  visualDensity: VisualDensity.adaptivePlatformDensity,
),
```

## 📝 Database Schema

The app uses a simple SQLite table with the following structure:

| Column   | Type    | Description                     |
|----------|---------|---------------------------------|
| id       | INTEGER | Primary key, auto-incrementing  |
| title    | TEXT    | Expense description             |
| amount   | REAL    | Expense amount                  |
| category | TEXT    | Expense category                |
| date     | TEXT    | Date of expense (ISO 8601 format) |

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 🙏 Acknowledgments

- Sqflite package for seamless SQLite integration
- Fl Chart for beautiful data visualizations
- Provider for simple yet powerful state management
