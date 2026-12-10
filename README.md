# 📚 Librr Management

A cross-platform **Flutter** library management app for tracking books, borrowing activity, member requests, and reading progress — built with **Riverpod** for state management and **Hive** for local persistence.

## ✨ Features

- **Book Catalog** — Add, browse, and manage your library's book collection
- **Borrowed Books** — Track which books are currently checked out and by whom
- **Requested Books** — Manage member requests for books not yet borrowed
- **Finished Books** — Keep a record of completed/returned books
- **Member Management** — Maintain a directory of library members
- **Notifications** — Local push notifications (e.g. due dates, request updates) via `flutter_local_notifications`
- **Biometric Authentication** — Secure access using `local_auth`
- **Charts & Stats** — Visual insights into library activity via `fl_chart`
- **Image Support** — Upload book/member photos with `image_picker`

## 🛠 Tech Stack

| Category | Package |
|---|---|
| Framework | Flutter (Dart SDK `^3.5.4`) |
| State Management | `flutter_riverpod ^3.4.3` |
| Local Storage | `hive` / `hive_flutter` |
| Notifications | `flutter_local_notifications` |
| Authentication | `local_auth` |
| Fonts / UI | `google_fonts`, `shimmer`, `cupertino_icons` |
| Charts | `fl_chart` |
| Media | `image_picker` |
| Utilities | `intl`, `path_provider`, `shared_preferences` |

## 📱 Supported Platforms

Android · iOS · Web · Windows · macOS · Linux

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart `^3.5.4` compatible)
- Android Studio / Xcode (for mobile builds) or a supported browser (for web)

### Installation

```bash
# Clone the repository
git clone https://github.com/AswinNambala/Librr-Management.git
cd Librr-Management

# Install dependencies
flutter pub get

# Generate Hive adapters (if models changed)
dart run build_runner build --delete-conflicting-outputs

# Run the app
flutter run
```

### Build

```bash
# Android
flutter build apk

# iOS
flutter build ios

# Web
flutter build web
```

## 📂 Project Structure

```
lib/
├── main.dart          # App entry point
├── models/            # Data models (Book, Member, etc.)
├── providers/          # Riverpod providers
├── screens/            # UI screens
├── widgets/            # Reusable UI components
└── services/           # Hive/local storage & notification services
```

> Note: adjust this section to match your actual `lib/` folder layout.

## 🖼 Assets

App icons and images are configured via `flutter_launcher_icons` and stored in `assets/`.

## 📄 License

Add your license here (e.g. MIT).

## 🤝 Contributing

Contributions, issues, and feature requests are welcome. Feel free to open a pull request or issue.
