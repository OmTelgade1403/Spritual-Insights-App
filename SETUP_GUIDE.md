# SETUP_GUIDE.md - Spiritual Insights App Setup

## ✅ Quick Start Checklist

### Phase 1: Initial Setup (5 minutes)
- [ ] Clone repository
- [ ] Run `flutter pub get`
- [ ] Verify Flutter version: `flutter --version` (requires 3.0.0+)

### Phase 2: Firebase Setup (15 minutes)
- [ ] Create Firebase project at https://console.firebase.google.com
- [ ] Name it: **spiritual-insights-app**
- [ ] Add Android app: package name `com.spiritualinsights.app`
- [ ] Add iOS app: bundle ID `com.spiritualinsights.app`
- [ ] Download `google-services.json` → Place in `android/app/`
- [ ] Download `GoogleService-Info.plist` → Place in `ios/Runner/`
- [ ] Enable Firestore Database (Start in test mode for development)
- [ ] Enable Authentication → Email/Password
- [ ] Enable Cloud Messaging

### Phase 3: API Keys (5 minutes)
- [ ] Get Google Generative AI key: https://makersuite.google.com/app/apikey
- [ ] Update `lib/services/sarthi_ai_service.dart` with API key
- [ ] Update `lib/firebase_options.dart` with Firebase credentials

### Phase 4: Build & Run (10 minutes)

#### Android
```bash
flutter pub get
flutter clean
flutter build apk --debug
flutter run
```

#### iOS
```bash
cd ios
pod install --repo-update
cd ..
flutter pub get
flutter run
```

## 📱 First Run Experience

1. **Splash Screen** - Beautiful Om animation (3 seconds)
2. **Authentication** - Sign up or login
3. **Onboarding** - Create user profile
4. **Home Screen** - Daily inspiration + menu
5. **Start Exploring** - Try Jap Mala or Books

## 🔧 Essential Configuration Files

### 1. Firebase Options (`lib/firebase_options.dart`)
```dart
// Fill in these values from Firebase Console
static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'YOUR_ANDROID_API_KEY',
  appId: '1:YOUR_PROJECT:android:YOUR_APP_ID',
  messagingSenderId: 'YOUR_MESSAGING_ID',
  projectId: 'spiritual-insights-app',
  storageBucket: 'spiritual-insights-app.appspot.com',
);
```

### 2. Sarthi AI (`lib/services/sarthi_ai_service.dart`)
```dart
final String apiKey = 'YOUR_GOOGLE_GENERATIVE_AI_API_KEY';
```

## 📊 Firestore Database Setup

Create these collections:

### users Collection
Document ID: {user.uid}
```
{
  "fullName": "John Doe",
  "email": "user@example.com",
  "phoneNumber": "+91...",
  "age": 25,
  "gender": "Male",
  "streakCount": 5,
  "totalJapCount": 540,
  "createdAt": "2024-03-15T10:30:00.000Z",
  "avatarUrl": "",
  "lastSeen": "2024-03-15"
}
```

### jap_logs Collection
```
{
  "userId": "user-uid",
  "count": 108,
  "mantra": "Hare Krishna",
  "date": "2024-03-15T00:00:00.000Z"
}
```

### books Collection
```
{
  "title": "Bhagavad Gita",
  "author": "Vyasa",
  "category": "Epics",
  "description": "...",
  "imageUrl": "...",
  "contentUrl": "...",
  "chapters": ["Chapter 1", "Chapter 2"...],
  "totalChapters": 18,
  "recommendedAge": [10, 15, 20, 25...]
}
```

### daily_inspirations Collection
```
{
  "verse": "Chapter 2, Verse 47",
  "devanagariText": "कर्मण्येवाधिकारस्ते...",
  "translation": "You have a right to perform...",
  "meaning": "Detailed explanation",
  "source": "Bhagavad Gita",
  "date": "2024-03-15"
}
```

## 🚀 Development Workflow

### Running the app
```bash
# Debug mode
flutter run

# Release mode
flutter run --release

# Specific device
flutter run -d device-id
```

### Hot reload
Press `r` while app is running to hot reload.
Press `R` to full restart.

### Testing
```bash
flutter test
```

### Building
```bash
# Android APK
flutter build apk --release

# iOS IPA
flutter build ios --release

# Web
flutter build web --release
```

## 🎨 Customization Guide

### Change Theme Colors
Edit `lib/config/theme.dart`:
```dart
static const Color deepSaffron = Color(0xFFD4A574); // Primary color
static const Color earthyBrown = Color(0xFF8B6F47);  // Secondary
```

### Change Font
Update fonts in `pubspec.yaml`:
```yaml
fonts:
  - family: Poppins
    fonts:
      - asset: assets/fonts/Poppins-Regular.ttf
```

### Add New Content
1. Add to Firestore collection
2. Create model in `lib/models/`
3. Create screen in `lib/screens/`
4. Add route to navigation

## 📞 Support Resources

- Flutter: https://flutter.dev/docs
- Firebase: https://firebase.google.com/docs
- Google Generative AI: https://ai.google.dev
- Provider: https://pub.dev/packages/provider

## ⚠️ Important Notes

1. **Security**: Never commit API keys or Firebase config to public repos
2. **Permissions**: Review and configure permissions for Android/iOS
3. **Testing**: Test on both Android and iOS devices before release
4. **Notifications**: Enable notifications in app settings
5. **Storage**: Plan for media storage (audio/video files)

## 🚨 Troubleshooting

### Build fails with podspec error (iOS)
```bash
cd ios
rm Podfile.lock
pod install --repo-update
cd ..
flutter clean
flutter run
```

### Firebase not connecting
- Verify `google-services.json` and `GoogleService-Info.plist` are in correct locations
- Check Firebase project ID matches in files
- Ensure internet connection

### Notifications not working
- Check permissions in Android manifest
- Verify FCM is enabled in Firebase project
- Test on actual device (not emulator)

### Sarthi AI not responding
- Verify API key is valid
- Check API quota in Google Cloud Console
- Test with simple query first

---

**Ready to build the spiritual app? Follow these steps and you'll be ready!** 🙏
