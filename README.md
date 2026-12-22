# Pulse (نبض)

A medical chat app where patients can ask doctors questions without revealing who they are. Built with Flutter and Firebase, with an Arabic interface.

<p>
  <img src="docs/screenshots/home.webp" width="240" alt="Home screen with the highest-rated doctors">
  <img src="docs/screenshots/search.webp" width="240" alt="Searching for a doctor">
  <img src="docs/screenshots/details.webp" width="240" alt="Doctor details with rating and bio">
  <img src="docs/screenshots/chat.webp" width="240" alt="A patient chatting with a doctor">
</p>

*Shown with sample data.*

## Features

**For patients**
- Start as a guest, with no account or personal details. Doctors see only a visitor number.
- Browse doctors rated 4 stars or higher on the home screen
- Search for doctors by name, specialty or rating
- Chat in real time and rate the doctor

**For doctors**
- Sign up with email or Google, with email verification and password reset
- Create a profile with a specialty and a short bio
- See and answer patient conversations in one place

Both sides get push notifications for new messages. The whole interface runs right to left, with one design system for every screen and dialog.

## Built with

| Area | Tools |
| :-- | :-- |
| App | Flutter, Dart |
| State management | Bloc / Cubit |
| Backend | Firebase Authentication, Cloud Firestore, Cloud Messaging |
| Local storage | Hive, Shared Preferences |
| UI | flutter_screenutil, google_fonts (IBM Plex Sans Arabic), skeletonizer |

## How it works

- **Guest sign-in** uses Firebase anonymous authentication and links the guest to the device, so a returning patient gets the same profile back.
- **Chat** listens to a Firestore stream, so new messages appear without refreshing.
- **Ratings** are a weighted average in which newer reviewers count slightly more. Each patient has one rating per doctor and can change it.

The code is organized by feature. Most features separate data from presentation, following MVVM with Cubits as the view models:

```
lib/
├── core/            # Colors, styles, services and shared widgets
└── features/
    ├── authorization/
    ├── chats/
    │   ├── data/            # Models and Firebase calls
    │   └── presentation/    # Cubits, screens and widgets
    ├── home/
    ├── layout/
    ├── profile/
    ├── search/
    └── settings/
```

## Run it locally

You need a Flutter version that includes Dart 3.10.0 or later, and your own Firebase project.

1. Clone the project and install the packages:

   ```bash
   git clone https://github.com/alaamorsi/napd.git
   cd napd
   flutter pub get
   ```

2. Run `flutterfire configure` to connect your Firebase project. Turn on Authentication (Anonymous, Email/Password and Google) and Cloud Firestore.
3. Push notifications use a service account key that is not in this repository. Without it, remove the `assets/notification_key/` line from `pubspec.yaml` so the app can build. Chat still works, but notifications are not sent.
4. Run the app with `flutter run`, or the widget tests with `flutter test`.

> **Known limitation:** the app sends notifications itself, using that key. A production version should send them from a server, such as Cloud Functions, so the key never ships inside the app.

## Author

**Alaa Morsy Fathy**, Flutter Developer · [GitHub](https://github.com/alaamorsi) · [LinkedIn](https://www.linkedin.com/in/alaa-morsy-fathy)
