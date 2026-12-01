# Application Commune — Taxi Users

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=flat-square&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=flat-square&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-Auth%20%7C%20DB%20%7C%20Storage-FFCA28?style=flat-square&logo=firebase&logoColor=black)
![Google Maps](https://img.shields.io/badge/Google%20Maps-API-4285F4?style=flat-square&logo=googlemaps&logoColor=white)
![Android](https://img.shields.io/badge/Android-APK-3DDC84?style=flat-square&logo=android)
![License](https://img.shields.io/badge/License-All%20Rights%20Reserved-red?style=flat-square)

> Flutter mobile application — **user side** of a taxi/ride-hailing platform.  
> Phone OTP authentication, real-time GPS tracking and Google Maps integration.

---

## 📱 Features

| Feature | Description |
|---------|-------------|
| 📞 **Phone Auth** | OTP verification via Firebase Auth (multi-country, default +225 🇨🇮) |
| 🗺️ **Live Map** | Google Maps with real-time GPS position |
| 📍 **Location Search** | Places autocomplete (Google Maps API) |
| 🔒 **Signup / Login** | Secure user registration with phone number |
| ⚙️ **Settings** | User preferences and profile management |
| 🌐 **Connectivity Check** | Graceful offline handling |

---

## 🏗️ Structure

```
lib/
├── main.dart                        # App entry point + Firebase init
├── authentication/
│   ├── login_screen.dart            # Phone number + country code login
│   ├── signup_screen.dart           # New user registration
│   └── otp_verification_screen.dart # OTP code input & verification
├── pages/
│   └── home_page.dart               # Map screen + location + search
├── global/
│   ├── global_var.dart              # Maps key read from --dart-define (see setup)
│   └── SettingsPage.dart
├── methods/
│   └── common_methods.dart          # Shared utilities
└── widgets/
    └── loading_dialog.dart
```

---

## ⚙️ Setup

### 1. Firebase

- Create a Firebase project at [console.firebase.google.com](https://console.firebase.google.com)
- Enable **Phone Authentication**
- Enable **Realtime Database** and **Storage**
- Download your `google-services.json` and place it in `android/app/` (ignored by Git).
  `android/app/google-services.example.json` shows the expected shape with fake values.

### 2. Google Maps API Key

The key is never written in a committed file. Restrict it in Google Cloud Console (Android app + package name,
Maps SDK and Places API only).

- **Android (map)**: add one line to `android/local.properties` (ignored by Git):

  ```properties
  MAPS_API_KEY=your-key
  ```

  `android/app/build.gradle` passes it to `AndroidManifest.xml` (`${MAPS_API_KEY}`).
- **Dart (places search)**: give it at build time:

  ```bash
  flutter run --dart-define=MAPS_API_KEY=your-key
  ```

  `lib/global/global_var.dart` reads it with `String.fromEnvironment('MAPS_API_KEY')`.

### 3. Run

```bash
flutter pub get
flutter run --dart-define=MAPS_API_KEY=your-key
```

---

## 🔐 Security

- No API key or Firebase configuration in the repository: `google-services.json`, `GoogleService-Info.plist` and
  `local.properties` are ignored by Git; the Maps key comes from `local.properties` and `--dart-define`.
- The Git history was cleaned of the keys committed in 2024 (git filter-repo). A key that was ever public is treated
  as compromised: revoked in Google Cloud Console, never reused.
- Every push is scanned by gitleaks, OSV-Scanner and Semgrep (`.github/workflows/security.yml`).

---

## 🛠️ Tech Stack

| Layer | Technology |
|-------|-----------|
| Framework | Flutter 3 + Dart |
| Authentication | Firebase Auth (Phone OTP) |
| Database | Firebase Realtime Database |
| Storage | Firebase Storage |
| Maps | Google Maps Flutter + Places API |
| Location | Geolocator |

---

## Author

**Aboubacar Sidick Meite** — [@ApollonASM8977](https://github.com/ApollonASM8977)  
M.S. Cybersecurity · Montclair State University

---

© 2026 Aboubacar Sidick Meite (ApollonASM8977) — All Rights Reserved

