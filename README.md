# Evently App 🎉

**Evently** is a Flutter application designed to help users explore, organize, and manage events through a simple and user-friendly interface.

## ✨ Features

- **Onboarding:** Introduction screens to welcome users to the app.
- **Authentication UI:** Login and registration screens.
- **Home Screen:** Browse events and explore different categories.
- **Event Categories:** Filter events by category, such as Sport, Birthday, Meeting, Book Club, and Exhibition.
- **Add Event:** Create an event by selecting its category, adding a title and description, choosing a date, and selecting a time.
- **Favorites:** Save and view favorite events.
- **Profile:** Manage app preferences and settings.
- **Dark & Light Mode:** Switch between different app themes.
- **Localization:** Support for English and Arabic.
- **Responsive UI:** Layouts designed to adapt to different screen sizes.

## 🛠️ Technologies & Packages

- **Flutter** – Cross-platform UI development.
- **Dart** – Programming language.
- **Provider** – State management.
- **SharedPreferences** – Local storage for app preferences.
- **Flutter Localizations** – Internationalization and localization.
- **Intl** – Date and time formatting.

## 📱 App Structure

The application includes the following main sections:

- Home
- Favorites
- Add Event
- Profile

## 🚀 Getting Started

### Prerequisites

Make sure you have the following installed:

- Flutter SDK
- Dart SDK
- Android Studio or Xcode
- A code editor such as VS Code or Android Studio

### Installation

1. Clone the repository:

   ```bash
   git clone YOUR_REPOSITORY_URL
   ```

2. Navigate to the project directory:

   ```bash
   cd evently_app
   ```

3. Get the dependencies:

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

## 🎨 Design

Evently uses a consistent design system with:

- Reusable custom widgets.
- Centralized theme colors and text styles.
- Light and dark themes.
- English and Arabic layouts.
- Consistent UI components across screens.

## 📂 Project Structure

```text
lib/
├── core/
│   ├── fonts/
│   ├── images/
│   ├── model/
│   ├── providers/
│   ├── shared_widgets/
│   ├── size/
│   └── theme/
│
├── features/
│   ├── add_event/
│   ├── favorite/
│   ├── home/
│   ├── profile/
│   ├── authentication/
│   └── onboarding/
│
└── l10n/
```

## 📌 Project Status

Evently is an ongoing Flutter project. Features and improvements are being added as development progresses.

## 👩‍💻 Developer

Developed with Flutter and Dart.

---

**Evently – Discover, Create & Enjoy Events!** 🎉
