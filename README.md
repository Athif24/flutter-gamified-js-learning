# Bloom

[![Version](https://img.shields.io/badge/version-1.0.0%2B3-blue)](https://github.com/Athif24/flutter_gamified_js_learning)
[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B.svg)](https://flutter.dev)

Bahasa Indonesia | [English](#-about-bloom)

---

## Tentang Bloom

Bloom adalah aplikasi pembelajaran JavaScript interaktif berbasis gamifikasi yang dibangun dengan Flutter. Aplikasi ini dirancang untuk membuat proses belajar JavaScript menjadi lebih menyenangkan melalui sistem hadiah, pencapaian, dan kompetisi antar pengguna.

## Fitur Utama

- **Kursus & Materi** — Panduan belajar terstruktur dari dasar hingga lanjutan
- **Quiz Interaktif** — Berbagai tipe soal: pilihan ganda, coding, essay, drag-and-drop, dan lainnya
- **Sistem Gamifikasi** — XP, level, badge, dan lives untuk memotivasi belajar
- **Leaderboard** — Kompetisi sehat antar pengguna
- **Store** — Beli item dan mystery box menggunakan jewel
- **Profil** — Pantau progres dan pencapaian belajar
- **Push Notification** — Notifikasi via Firebase FCM
- **Dark/Light Theme** — Pilih tema sesuai preferensi
- **Sound Effects** — Efek suara interaktif

## Tech Stack

| Teknologi | Kegunaan |
|:----------|:---------|
| Flutter 3.x / Dart | Framework mobile |
| Riverpod | State management |
| GoRouter | Navigasi |
| Dio | HTTP client |
| Firebase Core + FCM | Push notification |
| flutter_screenutil | Responsive scaling |
| tutorial_coach_mark | Tutorial overlay |
| flutter_animate | Animasi |
| Google Fonts (Nunito) | Tipografi |
| WebView / Video Player | Konten multimedia |

## Arsitektur

Proyek menggunakan struktur **feature-based**:

```
lib/
├── core/              # Auth, constants, logging, network, router, services, storage, utils
├── features/
│   ├── achievement/   # XP, level, badge, lives
│   ├── auth/          # Login, register, onboarding
│   ├── courses/       # Kursus, materi, quiz
│   ├── leaderboard/   # Peringkat pengguna
│   ├── profile/       # Profil & pengaturan
│   └── store/         # Shop, mystery box, inventory
├── shared/            # Providers, services, themes, widgets
├── app.dart
└── main.dart
```

## Memulai

### Prerequisites

- Flutter SDK ^3.8.1
- Dart SDK
- Android Studio / VS Code
- Backend API (Node.js)

### Installation

```bash
# Clone repository
git clone https://github.com/Athif24/flutter_gamified_js_learning.git

# Masuk ke direktori
cd flutter_gamified_js_learning

# Install dependencies
flutter pub get

# Jalankan aplikasi
flutter run
```

### Build APK

```bash
flutter build apk --release
```

## Screenshot

| Course List | Course Detail | Lesson |
|:-----------:|:-------------:|:------:|
| ![Course List](screenshots/course_list.jpg) | ![Course Detail](screenshots/course_detail.jpg) | ![Lesson](screenshots/lesson.jpg) |

| Quiz | Achievement | Leaderboard |
|:----:|:-----------:|:-----------:|
| ![Quiz](screenshots/quiz_pilihan.jpg) | ![Achievement](screenshots/achievement.jpg) | ![Leaderboard](screenshots/leaderboard.jpg) |

| Profile | Store |
|:-------:|:-----:|
| ![Profile](screenshots/profile.jpg) | ![Store](screenshots/store.jpg) |

## License

MIT License — lihat [LICENSE](LICENSE) untuk informasi lebih lanjut.

---

## About Bloom

Bloom is an interactive gamified JavaScript learning app built with Flutter. It is designed to make learning JavaScript more engaging through rewards, achievements, and user competitions.

## Key Features

- **Courses & Materials** — Structured learning paths from beginner to advanced
- **Interactive Quizzes** — Multiple question types: multiple choice, coding, essay, drag-and-drop, and more
- **Gamification System** — XP, levels, badges, and lives to motivate learning
- **Leaderboard** — Healthy competition among users
- **Store** — Buy items and mystery boxes using jewels
- **Profile** — Track learning progress and achievements
- **Push Notification** — Notifications via Firebase FCM
- **Dark/Light Theme** — Choose theme based on preference
- **Sound Effects** — Interactive sound effects

## Tech Stack

| Technology | Purpose |
|:-----------|:--------|
| Flutter 3.x / Dart | Mobile framework |
| Riverpod | State management |
| GoRouter | Navigation |
| Dio | HTTP client |
| Firebase Core + FCM | Push notifications |
| flutter_screenutil | Responsive scaling |
| tutorial_coach_mark | Tutorial overlay |
| flutter_animate | Animations |
| Google Fonts (Nunito) | Typography |
| WebView / Video Player | Multimedia content |

## Architecture

The project uses a **feature-based** structure:

```
lib/
├── core/              # Auth, constants, logging, network, router, services, storage, utils
├── features/
│   ├── achievement/   # XP, levels, badges, lives
│   ├── auth/          # Login, register, onboarding
│   ├── courses/       # Courses, materials, quizzes
│   ├── leaderboard/   # User rankings
│   ├── profile/       # Profile & settings
│   └── store/         # Shop, mystery box, inventory
├── shared/            # Providers, services, themes, widgets
├── app.dart
└── main.dart
```

## Getting Started

### Prerequisites

- Flutter SDK ^3.8.1
- Dart SDK
- Android Studio / VS Code
- Backend API (Node.js)

### Installation

```bash
git clone https://github.com/Athif24/flutter_gamified_js_learning.git
cd flutter_gamified_js_learning
flutter pub get
flutter run
```

### Build APK

```bash
flutter build apk --release
```

## Screenshots

| Course List | Course Detail | Lesson |
|:-----------:|:-------------:|:------:|
| ![Course List](screenshots/course_list.jpg) | ![Course Detail](screenshots/course_detail.jpg) | ![Lesson](screenshots/lesson.jpg) |

| Quiz | Achievement | Leaderboard |
|:----:|:-----------:|:-----------:|
| ![Quiz](screenshots/quiz_pilihan.jpg) | ![Achievement](screenshots/achievement.jpg) | ![Leaderboard](screenshots/leaderboard.jpg) |

| Profile | Store |
|:-------:|:-----:|
| ![Profile](screenshots/profile.jpg) | ![Store](screenshots/store.jpg) |

## License

MIT License — see [LICENSE](LICENSE) for details.
