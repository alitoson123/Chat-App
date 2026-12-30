# Chat App

A real-time group chat built with Flutter and Firebase.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white) ![Firebase](https://img.shields.io/badge/Firebase-FFCA28?logo=firebase&logoColor=black) ![Bloc](https://img.shields.io/badge/State-Bloc%2FCubit-5A45FF)

## Features

- Sign up and log in with email and password
- One shared chat room that updates instantly for everyone
- Separate bubble styles for your messages and other people's
- Clear messages for problems such as a weak password or an email already in use

## How it works

Messages are saved in a Firestore `messages` collection. `chatCubit` listens to that collection, ordered by time, and updates the screen whenever a message arrives.

```text
lib/
├── Cubits/     login, register and chat logic
├── Models/     ChatModel
├── Screens/    login, sign up and chat
└── Widgets/    bubbles, buttons, text fields
```

## Tech stack

Flutter · Bloc/Cubit · Firebase Authentication · Cloud Firestore

## Getting started

You need the Flutter SDK (Dart 3.6.2 or newer) and an Android or iOS device or emulator.

```bash
git clone https://github.com/alitoson123/Chat-App.git
cd Chat-App
flutter pub get
flutter run
```

To use your own Firebase project, enable Email/Password sign-in and Firestore, then run `flutterfire configure`.

## Author

**Ali Toson**, Flutter developer · [Portfolio](https://ali-toson.vercel.app) · [LinkedIn](https://www.linkedin.com/in/ali-toson/) · [GitHub](https://github.com/alitoson123)
