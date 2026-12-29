# Flutter E-Commerce App

A multi-screen Flutter smartphone shopping app built with **Firebase Authentication**, **Cloud Firestore**, and **Provider** state management.

**Flutter · Dart · Firebase Auth · Cloud Firestore · Provider · Google Sign-In**

---

## Features

- **Authentication & Account Recovery:**
  - Email and password registration with live password strength criteria (`lib/checkpassword.dart`) and email format validation (`email_validator`).
  - Email/password sign-in and **Google Sign-In** (`lib/provider/googlesignin.dart`).
  - Email verification gate with automatic status checks and resend support (`lib/screens/verifyemail.dart`).
  - Password reset via Firebase reset emails (`lib/screens/resetpassword.dart`).
- **Cloud Firestore User Profile:**
  - Stores user records in the `users` Firestore collection on registration.
  - Streams profile details in real time via `StreamBuilder` (`lib/shared/data_fromfirestore.dart`).
  - Supports updating username and deleting the user account and profile document (`lib/screens/profilepage.dart`).
- **Product Catalog & Cart:**
  - Displays an 8-item local smartphone catalog (`lib/classes/products.dart`) with branch locations, detail screens (`lib/screens/details_screen.dart`), and a shared cart counter in the AppBar (`lib/shared/appbar.dart`).
  - Manages cart items and running totals with `ChangeNotifier` (`lib/provider/cart.dart`) and supports removing items on the checkout screen (`lib/screens/checkout.dart`).

### Scope Notes
- The **Pay** button on the checkout screen is a UI placeholder; no payment gateway is integrated.
- The product list is defined locally in `lib/classes/products.dart`.
- `test/widget_test.dart` currently contains the default Flutter starter test template.

---

## Architecture Highlights

The app initializes Firebase in `lib/main.dart`, wraps `MaterialApp` in a `MultiProvider` (`Cart` and `GoogleSignInProvider`), and listens to `FirebaseAuth.instance.authStateChanges()` to route authenticated users through `VerifyEmailPage` into `Home`, or to `Login` when signed out.

---

## Prerequisites & Local Setup

### Prerequisites
- **Flutter SDK** and **Dart SDK** `^3.10.7`
- A **Firebase project** with Email/Password Auth, Google Sign-In, and Cloud Firestore enabled
- **FlutterFire CLI** (`dart pub global activate flutterfire_cli`)

### Run Locally
```bash
git clone https://github.com/eyas-nofal/ecommerceapp.git
cd ecommerceapp
flutter pub get
flutterfire configure
flutter run
```

> **Firebase config note:** Platform Firebase files (`lib/firebase_options.dart`, `android/app/google-services.json`, and `ios/Runner/GoogleService-Info.plist`) are intentionally excluded via `.gitignore`. Running `flutterfire configure` generates them for your own Firebase project.
