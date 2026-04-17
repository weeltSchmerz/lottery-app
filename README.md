# lucky_draw_app

A complete Flutter lottery app with 3 screens, Provider state management, and no backend required.

---

## 📁 Project Structure

```
luckydraw/
├── pubspec.yaml
└── lib/
    ├── main.dart                    # App entry, Provider setup
    ├── providers/
    │   └── game_provider.dart       # ChangeNotifier: numbers, win logic
    ├── screens/
    │   ├── login_screen.dart        # Entry: email + password + guest
    │   ├── home_screen.dart         # Number grid, wallet, buy ticket
    │   └── result_screen.dart       # Winning numbers + verdict
    └── widgets/
        └── number_ball.dart         # Reusable circular number display
```

---

## 🚀 How to Run

### 1. Create a new Flutter project
```bash
flutter create lucky_draw_app
cd lucky_draw_app
```

### 2. Replace files
Copy all files from this package into your project, replacing the defaults.

### 3. Install dependencies
```bash
flutter pub get
```

### 4. Run the app
```bash
flutter run
```

> Works on Android, iOS, and Web.

---

## 🎮 How to Play

1. **Login screen** → tap Login(random email and 4 character password), Register, or Continue as Guest
2. **Home screen** → tap up to 5 numbers from the 1–50 grid
3. Once 5 numbers are selected, **Buy Ticket** becomes active (yellow)
4. Tap **Buy Ticket** → app generates random winning numbers → goes to Results
5. **Results screen** shows winning numbers, your numbers, and Win/Lose verdict
6. Tap **Play Again** to reset and go back to Home

---

## 🧩 State Management

Uses `provider` package with a single `GameProvider`