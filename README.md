# SnapList 📝

A minimal, offline-first grocery and task list app for Android.

## ✨ Features

- 📱 **Android Only** - Optimized for Android devices
- 🎨 **Modern UI** - Clean, premium design with custom icons and colors
- 💾 **Offline First** - All data stored locally using Isar database
- ⚡ **Fast & Lightweight** - No internet required
- 🔐 **Privacy Focused** - All data stays on your device
- 🎯 **Multiple Lists** - Create and manage multiple lists with custom icons and colors
- 📊 **Progress Tracking** - See completion progress for each list
- 📜 **Activity History** - Track recent changes to your lists
- 🎨 **Customization** - Choose from 12 icons and 12 colors for each list

## 📱 Screenshots

<p align ="center">
  <img src="assets/screenshots/screenshot_01.jpg" width="200" alt="Home Screen" />
  <img src="assets/screenshots/screenshot_02.jpg" width="200" alt="Scan Screen" />
  <img src="assets/screenshots/screenshot_03.jpg" width="200" alt="History Screen" />
  <img src="assets/screenshots/screenshot_04.jpg" width="200" alt="Lists Screen" />
  <img src="assets/screenshots/screenshot_05.jpg" width="200" alt="Settings Screen" />
</p>

## 🛠️ Built With

- **Flutter** - UI framework
- **Riverpod** - State management
- **Isar** - Local database
- **SharedPreferences** - User preferences storage
- **Material Design 3** - Design system

## 🏗️ Building from Source

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Android SDK
- Java 17 or higher

### Build Steps

1. Clone the repository:
```bash
git clone https://github.com/sahilshingate01/snaplist.git
cd snaplist
```

2. Install dependencies:
```bash
flutter pub get
```

3. Generate Isar database code:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. Build the APK:
```bash
flutter build apk --release
```

The APK will be available at `build/app/outputs/flutter-apk/app-release.apk`

### Known Build Issues

Due to compatibility issues with older packages, you may need to manually patch the Isar package:

```bash
# Add namespace to Isar package
sed -i '' 's/android {/android {\n    namespace = "dev.isar.isar_flutter_libs"/' \
  ~/.pub-cache/hosted/pub.dev/isar_flutter_libs-3.1.0+1/android/build.gradle

# Update compileSdkVersion
sed -i '' 's/compileSdkVersion 30/compileSdkVersion 34/' \
  ~/.pub-cache/hosted/pub.dev/isar_flutter_libs-3.1.0+1/android/build.gradle
```

## 📦 Project Structure

```
lib/
├── core/
│   └── theme/          # App theme and colors
├── data/
│   ├── models/         # Isar data models
│   ├── repositories/   # Data access layer
│   └── services/       # Database & preferences services
├── features/
│   ├── home/          # Home screen
│   ├── lists/         # List management screens
│   ├── history/       # Activity history
│   ├── settings/      # App settings
│   ├── voice/         # Voice input (placeholder)
│   └── ocr/           # OCR scanning (placeholder)
├── providers/         # Riverpod state providers
└── widgets/           # Reusable widgets
```

## 🎯 Roadmap

### Implemented ✅
- [x] Database setup with Isar
- [x] User preference management
- [x] List creation with custom icons and colors
- [x] View all lists
- [x] Activity history tracking
- [x] Bottom navigation
- [x] Data persistence

### In Progress 🚧
- [ ] List item management (add, edit, delete, toggle)
- [ ] Username customization
- [ ] Export/import lists

### Planned 📋
- [ ] Voice input for adding items
- [ ] OCR scanning for receipts and shopping lists
- [ ] Search functionality
- [ ] Share lists
- [ ] Dark mode
- [ ] Categories and tags
- [ ] Reminders and notifications

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Icons from [Material Design Icons](https://fonts.google.com/icons)
- Font: [Manrope](https://fonts.google.com/specimen/Manrope)

## 📧 Contact

Sahil Shingate

e-mail: sahilshingate01@gmail.com

---

**Note:** This app is free and open source. No ads, no tracking, no internet required. Your data stays on your device.
