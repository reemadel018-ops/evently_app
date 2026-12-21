# 🎉 Evently – Event Planning App

**Evently** is a Flutter application designed to make discovering, creating, and managing events easier. Users can explore events, view event details, and manage their own events through a clean and user-friendly interface.

## ✨ Features

- **User Authentication:** Register and log in using Firebase Authentication.
- **Google Sign-In:** Sign in using a Google account.
- **Event Management:** Create, edit, and manage events.
- **Event Details:** View detailed information about each event.
- **Localization:** Supports Arabic and English languages.
- **Theme Management:** Switch between light and dark themes.
- **User Profile:** Manage user-related information.
- **Cloud Database:** Store and manage application data using Cloud Firestore.
- **Responsive UI:** Clean interface designed for a smooth user experience.

## 🛠️ Technologies & Packages

- **Flutter & Dart** – Cross-platform application development.
- **Firebase Core** – Firebase integration.
- **Firebase Authentication** – User authentication.
- **Cloud Firestore** – Cloud database.
- **Google Sign-In** – Google authentication.
- **Provider** – State management.
- **Google Fonts** – Custom typography.
- **Flutter Localizations & Intl** – Multi-language support.

## 🚀 Getting Started

### Prerequisites

Make sure you have installed:

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- Firebase account

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/reemadel018-ops/evently_app.git
   ```

2. Navigate to the project directory:

   ```bash
   cd evently_app
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Configure Firebase for your project:

   - Create a Firebase project.
   - Register your Android/iOS application.
   - Configure Firebase using FlutterFire CLI.
   - Add the required Firebase configuration files.
   - Enable the authentication providers you want to use.

5. Run the application:

   ```bash
   flutter run
   ```

## 📂 Project Structure

```text
lib/
├── core/
│   ├── utils/
│   └── ...
├── l10n/
├── models/
├── providers/
├── screens/
├── widgets/
├── firebase_options.dart
└── main.dart

assets/
└── images/
```

## 🔥 Firebase Integration

Evently uses Firebase services for:

- User authentication.
- Google Sign-In.
- Cloud Firestore for storing and retrieving application data.

## 🌍 Localization

The application supports:

- 🇬🇧 English
- 🇪🇬 Arabic

Users can switch between supported languages.

## 👩‍💻 Developer

**Reem Adel**

- GitHub: [@reemadel018-ops](https://github.com/reemadel018-ops)
- Project Repository: [Evently App](https://github.com/reemadel018-ops/evently_app)

---

⭐ If you find this project interesting, feel free to explore the repository!
