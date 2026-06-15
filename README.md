# Peblo 🤖

An interactive storytelling and educational learning app built with Flutter. Follow Pip the Robot through engaging stories with text-to-speech narration, then test your comprehension with dynamic quizzes. Perfect for children's learning and entertainment!

## ✨ Features

- **📖 Interactive Stories** - Engaging narratives narrated with text-to-speech
- **🎙️ Text-to-Speech** - Natural speech synthesis with customizable pitch and speed
- **🎯 Dynamic Quizzes** - Interactive multiple-choice questions based on story content
- **🎨 Animated Character** - Pip the Robot responds to story events with Lottie animations
- **🎉 Celebration Effects** - Confetti animations celebrate correct answers
- **✨ Smooth Transitions** - Beautiful animations powered by flutter_animate
- **🎭 Custom Design** - Modern UI with custom Fredoka font and carefully crafted theme
- **📱 Cross-Platform** - Runs on iOS, Android, macOS, Linux, and Web

## � Screenshots

<p align="center">
  <img src="assets/screenshots/story_screen.jpg" width="23%" alt="Story Screen">
  <img src="assets/screenshots/reading_story.jpg" width="23%" alt="Reading Story">
  <img src="assets/screenshots/quiz_screen.jpg" width="23%" alt="Quiz Screen">
  <img src="assets/screenshots/right_option.jpg" width="23%" alt="Correct Answer">
</p>

<p align="center">
  <img src="assets/screenshots/wrong_option.jpg" width="30%" alt="Wrong Answer">
</p>

## �📋 Prerequisites

- **Flutter**: Version 3.11.5 or higher
- **Dart**: Version 3.11.5 or higher
- **Platform Requirements**:
  - **iOS**: iOS 11.0 or higher
  - **Android**: API level 21 or higher
  - **macOS**: macOS 10.11 or higher
  - **Linux**: GTK 3.0 or higher
  - **Web**: Any modern browser

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/abhay-pratap-singh-7/peblo.git
cd peblo
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Run the App

**Development:**
```bash
flutter run
```

**Release Build:**
```bash
flutter run --release
```

## 📱 Building for Different Platforms

### Android

```bash
# Development APK
flutter build apk --debug

# Release APK
flutter build apk --release

# Split APKs by architecture (optimized)
flutter build apk --split-per-abi
```

### iOS

```bash
flutter build ios --release
```

### macOS

```bash
flutter build macos --release
```

### Linux

```bash
flutter build linux --release
```

### Web

```bash
flutter build web --release
```

## 📁 Project Structure

```
lib/
├── main.dart                 # App entry point
├── story_screen.dart         # Story display with text-to-speech
├── quiz_screen.dart          # Quiz with multiple-choice questions
├── pip_pet.dart              # Animated character component
└── theme.dart                # App theming and styling

assets/
├── animations/               # Lottie animation files
│   ├── story.json           # Pip's story animation
│   ├── quiz.json            # Pip's quiz animation
│   ├── right.json           # Pip's correct answer celebration
│   └── wrong.json           # Pip's incorrect answer reaction
└── fonts/                    # Custom fonts
    └── fredoka.ttf          # Fredoka font family

```

## 🎮 How It Works

1. **Story Screen**: Users read/listen to an engaging story about Pip the Robot with automated text-to-speech narration
2. **Auto-Transition**: Once the narration completes, the app automatically navigates to the quiz screen
3. **Quiz Screen**: Users answer multiple-choice questions about the story
4. **Feedback**: 
   - ✅ Correct answers trigger confetti animations and celebration
   - ❌ Wrong answers prompt Pip to react with a sad animation

## 🛠️ Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| flutter_tts | ^4.1.0 | Text-to-speech narration |
| lottie | ^3.3.3 | Animated character and effects |
| confetti | ^0.7.0 | Celebration animations |
| flutter_animate | ^4.5.0 | Smooth UI transitions |
| cupertino_icons | ^1.0.8 | iOS-style icons |

See `pubspec.yaml` for complete dependency list and version constraints.

## 🎨 Customization

### Modify the Story

Edit the story text in [lib/story_screen.dart](lib/story_screen.dart):

```dart
final String _storyText = "Your custom story here...";
```

### Customize TTS Settings

Adjust text-to-speech parameters in [lib/story_screen.dart](lib/story_screen.dart):

```dart
await _tts.setSpeechRate(0.45);    // Speed (0.0-1.0)
await _tts.setPitch(1.3);          // Pitch (0.5-2.0)
```

### Add New Quiz Questions

Update the quiz data in [lib/quiz_screen.dart](lib/quiz_screen.dart):

```dart
const String rawJsonFromBackend = '''
{
  "question": "Your question here?",
  "options": ["Option 1", "Option 2", "Option 3", "Option 4"],
  "answer": "Correct Option"
}
''';
```

### Change the Theme

Modify colors and styling in [lib/theme.dart](lib/theme.dart)

### Replace Animations

Substitute `.json` files in `assets/animations/` with your own Lottie animations

## 🐛 Troubleshooting

### Text-to-Speech Not Working

- **Android**: Ensure Text-to-Speech engine is installed on device
- **iOS**: Check privacy settings allow microphone/speaker access
- **Workaround**: Try restarting the app or using `flutter run --release`

### Animations Not Playing

- Check that Lottie JSON files exist in `assets/animations/`
- Verify paths in `pubspec.yaml` are correctly configured
- Try running `flutter clean && flutter pub get && flutter run`

### Build Errors

```bash
# Clean build cache
flutter clean
flutter pub get

# For iOS issues
cd ios
rm -rf Pods
rm Podfile.lock
cd ..
flutter pub get
```

### Hot Reload Not Working with TTS

Use **Hot Restart** or full app restart, as TTS plugin channels require full initialization

## 📊 Performance Tips

- Use `--split-per-abi` when building APKs for Play Store (smaller downloads)
- Enable ProGuard for release builds on Android
- Use `--obfuscate` for production Flutter builds
- Test on real devices rather than emulators for TTS performance

## 🤝 Contributing

Contributions are welcome! Here's how you can help:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👨‍💻 Author

Created with ❤️ by [Abhay Pratap Singh]

## 🙋 Support

Found a bug or have a feature request? [Open an issue](https://github.com/abhay-pratap-singh-7/peblo/issues)

---

**Happy Learning with Pip! 🎉**
