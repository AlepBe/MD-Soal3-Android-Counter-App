# Android Counter App

![Flutter](https://img.shields.io/badge/Flutter-3.50.3-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.14.3-0175C2?logo=dart&logoColor=white)
![Material 3](https://img.shields.io/badge/UI-Material%203-2563EB)
![Platform](https://img.shields.io/badge/Platform-Android-3DDC84?logo=android&logoColor=white)
[![Release v1.0.0](https://img.shields.io/badge/APK%20Release-v1.0.0-0F172A?logo=github)](https://github.com/AlepBe/MD-Soal3-Android-Counter-App/releases/tag/v1.0.0)

## 1. Application Description

**Android Counter App** is a modern, minimalist, and responsive Android mobile application built with **Flutter** and **Dart** using **Material 3** design principles. It provides intuitive integer counter operations—incrementing, decrementing (including negative numbers), and resetting—paired with automatic, real-time parity classification (**`GENAP`** / Even and **`GANJIL`** / Odd).

## 2. Purpose of the Application

This project was developed to fulfill **Problem 3 (Case Study II: Android Counter App)** of the **Google Developer Groups on Campus (GDGoC) Universitas Sriwijaya (UNSRI) Mobile Development Assignment**. Specifically, the application demonstrates:

- Clean reactive UI state management using Flutter's built-in `StatefulWidget` and `setState()`.
- Modular, maintainable widget composition without unnecessary third-party packages.
- Accurate mathematical parity logic across positive integers, zero, and negative integers.
- Responsive Material 3 mobile interface design and automated widget testing.

---

## 3. Technologies Used

| Category | Technology |
| :--- | :--- |
| **Framework** | Flutter `3.50.3` (Stable Channel) |
| **Programming Language** | Dart `3.14.3` |
| **Design System** | Material 3 (`useMaterial3: true`, `package:material_ui/material_ui.dart`) |
| **State Management** | Flutter built-in `setState()` (`StatefulWidget`) |
| **Target Platform** | Android (verified on **Google Pixel 7** Emulator) |
| **Testing & Linting** | `flutter_test`, `flutter_lints` |

---

## 4. Core Features

### Initial Value (`0`)
When the application launches, the counter initializes at **`0`**, prominently displayed inside the primary card under the **`Current Count`** heading with an initial **`GENAP`** (Even) classification badge.

### Increment (`+1`)
Pressing the primary **Royal Blue `+1 Increment`** button triggers `_incrementCounter()`, which increments the integer state by `1` inside `setState()` (e.g., `0 → 1 → 2`) and immediately refreshes both the displayed value and its parity badge.

### Decrement (`-1`)
Pressing the distinct **Deep Navy `-1 Decrement`** button triggers `_decrementCounter()`, which decrements the integer state by `1` inside `setState()`. Negative values are fully supported (e.g., `0 → -1 → -2`), and large numbers scale cleanly within the display card without clipping.

### Reset
Pressing the neutral outlined **`Reset`** button triggers `_resetCounter()`, returning the counter value back to **`0`** from any positive or negative integer and automatically restoring the classification badge to **`GENAP`**.

### Even & Odd Number Classification (`GENAP` / `GANJIL`)
Every state update automatically evaluates the current integer parity using `_counter % 2 == 0`:
- **`GENAP` (Even)**: Displayed with a soft blue badge (`#DBEAFE` / `#1D4ED8`) whenever the number is divisible by `2` (e.g., `..., -4, -2, 0, 2, 4, ...`).
- **`GANJIL` (Odd)**: Displayed with a high-contrast amber badge (`#FEF3C7` / `#B45309`) whenever the number is not divisible by `2` (e.g., `..., -3, -1, 1, 3, ...`).
- Because Dart's `%` operator implements Euclidean modulo (`(-1) % 2 == 1` and `(-2) % 2 == 0`), negative odd and negative even numbers are classified accurately without edge-case bugs.

---

## 5. Project Structure

```text
MD-Soal3-Android-Counter-App/
├── android/                             # Native Android Gradle & manifest configuration
├── lib/
│   ├── main.dart                        # Application entry point, Material 3 theme, and counter state logic
│   └── widgets/
│       ├── classification_badge.dart    # Animated pill badge for GENAP / GANJIL classification
│       └── counter_action_button.dart   # Reusable styled button for Increment (+1) and Decrement (-1)
├── screenshots/                         # Authentic screenshots captured on Google Pixel 7 emulator
│   ├── initial_screen.png
│   ├── increment_screen.png
│   ├── decrement_screen.png
│   └── reset_screen.png
├── test/
│   └── widget_test.dart                 # Automated widget & responsive layout test suite
├── .gitignore                           # Git ignore rules for build caches, local configs, and secrets
├── analysis_options.yaml                # Dart analyzer and lint rules
├── github.txt                           # Public GitHub repository URL for submission
├── pubspec.yaml                         # Project metadata and Flutter dependencies
├── pubspec.lock                         # Locked dependency versions for reproducible builds
└── README.md                            # Project documentation
```

---

## 6. Application Screenshots (Google Pixel 7 Emulator)

All screenshots below were captured directly from the running application on the **Google Pixel 7** Android emulator (`1080 × 2400`):

| Initial State (`0` — `GENAP`) | Increment (`1` — `GANJIL`) | Decrement (`-1` — `GANJIL`) | Reset (`0` — `GENAP`) |
| :---: | :---: | :---: | :---: |
| ![Initial Screen](screenshots/initial_screen.png) | ![Increment Screen](screenshots/increment_screen.png) | ![Decrement Screen](screenshots/decrement_screen.png) | ![Reset Screen](screenshots/reset_screen.png) |

---

## 7. Installation & Running the Project

### Prerequisites
- **Flutter SDK** (`>= 3.50.0`) and **Dart SDK** (`^3.14.3`)
- **Android SDK** with an Android Emulator (e.g., **Pixel 7**) or a physical Android device with USB Debugging enabled

### Steps

1. **Clone the repository:**
   ```bash
   git clone https://github.com/AlepBe/MD-Soal3-Android-Counter-App.git
   cd MD-Soal3-Android-Counter-App
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run static code analysis and automated widget tests:**
   ```bash
   flutter analyze
   flutter test
   ```

4. **Launch the application on an Android emulator or connected device:**
   ```bash
   flutter run
   ```

---

## 8. APK Release (`v1.0.0`) & Building From Source

### Pre-Built APK Download (`v1.0.0`)
- **Direct APK Download (`app-release.apk`)**: [https://github.com/AlepBe/MD-Soal3-Android-Counter-App/releases/download/v1.0.0/app-release.apk](https://github.com/AlepBe/MD-Soal3-Android-Counter-App/releases/download/v1.0.0/app-release.apk)
- **GitHub Release Page (`v1.0.0`)**: [https://github.com/AlepBe/MD-Soal3-Android-Counter-App/releases/tag/v1.0.0](https://github.com/AlepBe/MD-Soal3-Android-Counter-App/releases/tag/v1.0.0)

### Building the Release APK Manually
To build an optimized production Android APK from source:

```bash
flutter build apk --release
```

Once the build completes, the generated APK is saved at:

```text
build/app/outputs/flutter-apk/app-release.apk
```
