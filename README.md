# Evently App 🎉

**Evently** is a Flutter application designed to help users discover, organize, and manage events through a clean and user-friendly interface.

## ✨ Features

- **Onboarding:** Introduction screens for new users.
- **Authentication:** Login and registration screens.
- **Home:** Browse events and explore different categories.
- **Event Categories:** Explore and filter events by category.
- **Add Event:** Create events by entering a title and description, selecting a category, and choosing a date and time.
- **Event Details:** View event information. *(Planned)*
- **Edit Event:** Update existing event information. *(Planned)*
- **Favorites:** Save and view favorite events.
- **Profile:** Manage user preferences.
- **Dark & Light Mode:** Switch between app themes.
- **Localization:** English and Arabic language support.

## 🛠️ Technologies & Packages

- **Flutter** – Cross-platform UI development.
- **Dart** – Programming language.
- **Provider** – State management.
- **SharedPreferences** – Local storage for app preferences.
- **Flutter Localizations** – Localization support.
- **Intl** – Date and time formatting.

## 📂 Project Structure

The project follows a feature-based structure to keep the code organized and maintainable.

```text
lib/
│
├── core/
│   ├── colors/
│   ├── fonts/
│   ├── images/
│   ├── model/
│   ├── providers/
│   ├── routes/
│   ├── shared_widgets/
│   ├── size/
│   └── theme/
│
├── features/
│   ├── add_event/
│   ├── auth/
│   ├── edit_event/       # Planned
│   ├── event_details/    # Planned
│   ├── favorite_screen/
│   ├── home_screen/
│   ├── onboarding/
│   ├── profile_screen/
│   └── tabs/
│
├── l10n/
│
└── main.dart
```

### Folder Organization

- **core:** Contains shared resources and reusable components used throughout the application.
- **features:** Contains the different features and screens of the app.
- **l10n:** Contains localization files for supported languages.
- **main.dart:** Application entry point.

## 🎨 UI & Design

- Reusable custom widgets.
- Centralized colors, fonts, and theme configuration.
- Light and dark themes.
- English and Arabic support.
- Consistent design across application screens.

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- Xcode (for iOS development)

### Installation

1. Clone the repository:

   ```bash
   git clone YOUR_REPOSITORY_URL
   ```

2. Navigate to the project directory:

   ```bash
   cd evently_app
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Generate localization files:

   ```bash
   flutter gen-l10n
   ```

5. Run the application:

   ```bash
   flutter run
   ```

## 📌 Project Status

Evently is an ongoing Flutter project. More features and improvements are planned, including Event Details and Edit Event.

## 👩‍💻 Developer

Developed using Flutter and Dart.

---

**Evently – Discover, Create & Enjoy Events!** 🎉