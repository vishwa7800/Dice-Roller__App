# 🎲 Dice Roller - Flutter App

A clean, modern, and interactive Dice Roller application built with **Flutter** and **Material 3**. This app provides a smooth user experience for rolling either one or two dice with beautiful animations and responsive design.

## 🚀 Features

### 🏠 Home Screen
- **Modern Interface**: Uses Material 3 design principles with rounded cards and a clean layout.
- **Selection Modes**: Choose between rolling a single die or two dice.

### 🎲 Single Die Mode
- **Animated Roll**: Smooth rotation and scale animation when rolling.
- **Live Result**: Displays "You rolled X!" below the die.
- **Control**: Includes Reset and Back buttons for easy navigation.

### 🎲🎲 Double Dice Mode
- **Dual Animation**: Both dice animate independently.
- **Calculated Results**: Shows individual values and the total sum.
- **Special Messages**:
  - 🐍 **Snake Eyes!** (Total = 2)
  - 🍀 **Lucky Seven!** (Total = 7)
  - 💎 **Double Six!** (Total = 12)
  - 🔄 **Roll Again!** (For all other totals)

### 🎨 UI/UX Highlights
- **Material 3**: Leverages the latest Material Design components and color schemes.
- **Responsive**: Full support for both Portrait and Landscape orientations.
- **Safe Controls**: The "Roll" button is automatically disabled during animations to prevent glitches.
- **Clean Architecture**: Modular code structure with separated logic (Controller), UI (Screens), and Reusable Widgets.

---

## 🛠️ Tech Stack
- **Framework**: Flutter
- **Language**: Dart
- **Design System**: Material 3
- **State Management**: ChangeNotifier (Modular Controller)

---

## 📂 Project Structure
```text
lib/
├── constants.dart            # App-wide strings and styling
├── dice_controller.dart      # Business logic and randomization
├── dice_widget.dart          # Reusable animated dice component
├── home_screen.dart          # Main entry screen
├── dice_selection_screen.dart # Mode selection UI
├── single_dice_screen.dart   # UI for 1 die mode
├── double_dice_screen.dart   # UI for 2 dice mode
└── main.dart                 # App configuration and theme
```

---

## ⚙️ Installation & Setup

1. **Clone the repository**:
   ```bash
   git clone https://github.com/YOUR_USERNAME/dice-roller-flutter.git
   ```

2. **Navigate to the project folder**:
   ```bash
   cd dice-roller-flutter
   ```

3. **Install dependencies**:
   ```bash
   flutter pub get
   ```

4. **Run the app**:
   ```bash
   flutter run
   ```

---
