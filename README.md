# My Journal App

A cross-platform personal journaling app built with **Flutter** and **Firebase**. Each user signs up with an email and password, writes journal entries, and sees only their own entries, stored securely in the cloud with Cloud Firestore.

## Features

- **Account sign-up and sign-in** with Firebase Authentication (email and password), with form validation for email format, password length and matching passwords.
- **Auto sign-in routing**: the app listens to the Firebase auth state and sends you to your journal or to the sign-in screen automatically.
- **Create and edit journal entries** with a title and content, validated before saving (title 3 to 100 characters, content must not be too short).
- **Personal journal feed**: entries are loaded for the signed-in user only and sorted newest first.
- **Cloud storage**: every entry is saved to a `journals` collection in Cloud Firestore with its title, content, owner, timestamp and keywords.
- **Drawer menu** showing the signed-in account, with a sign-out option.
- **Loading and error feedback**: a progress indicator while saving and alert dialogs when something goes wrong.

## Tech stack

| Area | Technology |
|---|---|
| Language | Dart |
| UI framework | Flutter (Material) |
| Authentication | Firebase Authentication |
| Database | Cloud Firestore |
| Platforms | Android, iOS, Web, macOS, Windows, Linux |

## Architecture

The app follows a simple **Model / View / Controller** structure:

```
lib/
├── main.dart                     App entry point, Firebase init and routes
├── firebase_options.dart         Generated Firebase config (FlutterFire CLI)
├── model/                        Screen state and the JournalEntry data model
│   ├── journalentry.dart         Entry fields and Firestore conversion
│   └── *_model.dart              Form values and validators per screen
├── view/                         Screens (UI)
│   ├── start_dispatcher.dart     Chooses Home or Sign In from auth state
│   ├── signin_screen.dart
│   ├── createaccount_screen.dart
│   ├── home_screen.dart          List of entries and drawer
│   ├── editjournal_screen.dart   Create or edit an entry
│   └── show_alert.dart
└── controller/                   Screen logic and Firebase calls
    └── firebase_controller.dart  Sign in/out, create user, add/fetch/update entries
```

## Getting started

1. Install the [Flutter SDK](https://docs.flutter.dev/get-started/install).
2. Clone the repository:
   ```bash
   git clone https://github.com/harshithabommi2025/myjournalapp.git
   cd myjournalapp
   flutter pub get
   ```
3. Connect your own Firebase project (recommended), using the [FlutterFire CLI](https://firebase.google.com/docs/flutter/setup):
   ```bash
   flutterfire configure
   ```
   In the Firebase console, enable **Email/Password** sign-in and create a **Cloud Firestore** database.
4. Run the app:
   ```bash
   flutter run
   ```

## How to use

1. Create an account, or sign in if you already have one.
2. Tap the **+** button on the Home screen to write a new entry.
3. Tap an entry to edit it, then tap the check mark to save.
4. Open the drawer menu to see your account or sign out.

## Author

**Harshitha Bommi**  
GitHub: [@harshithabommi2025](https://github.com/harshithabommi2025) · LinkedIn: [bommi-harshitha](https://www.linkedin.com/in/bommi-harshitha-4686ba250)
