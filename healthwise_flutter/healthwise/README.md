# HealthWise – Digital Health Literacy Support System

A beginner-friendly Flutter application that helps users understand health information, take quizzes, check misinformation, and track their learning progress.

---

## 📁 Folder Structure

```
lib/
├── main.dart                    ← App entry point + bottom navigation shell
├── constants/
│   └── app_constants.dart       ← Colors, text styles, spacing, theme
├── models/
│   ├── quiz_model.dart          ← QuizQuestion data model
│   └── lesson_model.dart        ← LessonModel data model
├── services/
│   ├── app_state.dart           ← Global state (score, progress, settings)
│   └── local_data.dart          ← All static data (lessons, quiz, tips, keywords)
├── screens/
│   ├── home_screen.dart         ← Home with greeting, search, feature grid
│   ├── learn_screen.dart        ← Lesson list + learn detail page
│   ├── quiz_screen.dart         ← Quiz with options, feedback, result screen
│   ├── misinformation_screen.dart ← Keyword-based misinformation checker
│   ├── health_trends_screen.dart  ← Charts (bar + pie) with key insights
│   └── profile_screen.dart      ← Profile, badges, progress, accessibility
└── widgets/
    ├── feature_card.dart        ← FeatureCard, LessonCard, InfoCard, DailyTipCard, BadgeChip
    └── custom_button.dart       ← Reusable primary/outlined button
```

---

## 🚀 How to Run

### Prerequisites
- Flutter SDK 3.x installed → https://flutter.dev/docs/get-started/install
- Android Studio or VS Code with Flutter extension
- An emulator or physical device

### Steps

```bash
# 1. Clone or unzip the project
cd healthwise

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

For web:
```bash
flutter run -d chrome
```

---

## 📦 pubspec.yaml Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.2       # State management
  fl_chart: ^0.68.0      # Charts for Health Trends screen
  cupertino_icons: ^1.0.6

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
```

Install with:
```bash
flutter pub get
```

---

## 🖥️ Screens Overview

| Screen | Description |
|--------|-------------|
| **Home** | Greeting, search bar, 4-feature grid, daily tip, quick stats |
| **Learn** | Searchable lesson list; tap opens detailed lesson content |
| **Quiz** | 7 questions, radio options, instant feedback, result screen with score |
| **Misinformation Checker** | Keyword-based claim analyser; links to WHO/CDC/NHS |
| **Health Trends** | Bar chart (yearly usage), pie chart (condition split), key insights |
| **Profile** | Avatar, progress bar, badges, completed lessons, accessibility toggles |

---

## ✨ Features Implemented

- ✅ Bottom Navigation Bar with 4 tabs
- ✅ Card-based UI throughout
- ✅ Quiz with 7 questions, scoring (+2 pts per correct), and result screen
- ✅ Keyword-based misinformation checker (warning / safe / neutral)
- ✅ Health trends with `fl_chart` bar and pie charts
- ✅ Gamification: points system + badge awards
- ✅ Large Text accessibility toggle
- ✅ Language selector in profile
- ✅ Daily health tip (changes daily by weekday)
- ✅ Lesson detail pages with "Mark as Complete"
- ✅ AppState via Provider for global state management
- ✅ Consistent theme: AppColors, AppTextStyles, AppSpacing constants
- ✅ Reusable widgets: FeatureCard, LessonCard, InfoCard, BadgeChip, CustomButton

---

## 🔮 Suggested Future Improvements

### 1. Persistent Storage
Replace in-memory state with `shared_preferences` or `hive` to save progress between sessions.

```bash
flutter pub add shared_preferences
```

### 2. Real Text-to-Speech
Add `flutter_tts` for reading lesson content aloud (accessibility).

```bash
flutter pub add flutter_tts
```

### 3. External Link Navigation
Add `url_launcher` to open WHO/CDC/NHS in the browser from the Misinformation screen.

```bash
flutter pub add url_launcher
```

### 4. More Lesson Content
Add more lessons, quiz questions, and topic categories in `local_data.dart` — no structural changes needed.

### 5. AI-Powered Misinformation Checker
Replace the keyword checker with an API call to a language model or a dedicated fact-check service.

### 6. Notifications
Use `flutter_local_notifications` for daily health tip reminders.

### 7. Authentication
Add `firebase_auth` if you want user accounts and cloud-synced progress.

### 8. Animations
Use `AnimatedSwitcher` or `Hero` transitions between screens for a polished feel.

---

## 🎨 Design System

All design tokens live in `lib/constants/app_constants.dart`:

| Token | Example |
|-------|---------|
| `AppColors.primary` | `#2196F3` (Blue) |
| `AppColors.accent` | `#4CAF50` (Green) |
| `AppColors.warning` | `#FFA726` (Orange) |
| `AppColors.error` | `#E53935` (Red) |
| `AppTextStyles.heading1` | Bold 22sp |
| `AppTextStyles.body` | Regular 14sp |
| `AppSpacing.md` | 16px padding |
| `AppRadius.card` | 14px border radius |

---

## 📝 Notes for Beginners

- **`setState`** is used inside stateful widgets for local UI state (quiz answers, search text).
- **`Provider`** (`ChangeNotifier`) is used for global state (score, badges, settings).
- **`const`** constructors are used wherever possible for performance.
- **`IndexedStack`** in `MainShell` keeps tab state alive when switching between tabs.
- All data is stored in `local_data.dart` — easy to add more content without touching UI.
