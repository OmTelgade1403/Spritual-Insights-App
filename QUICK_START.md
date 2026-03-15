# 🚀 QUICK START - Spiritual Insights App

## What You Have
A **COMPLETE Flutter application** ready for Firebase setup and deployment.

## ⚡ Ultra-Quick Setup (3 Steps)

### Step 1: Install Dependencies (2 min)
```bash
cd spiritual_app
flutter pub get
```

### Step 2: Setup Firebase (10 min)
1. Go to https://console.firebase.google.com
2. Create new project: "spiritual-insights-app"
3. Add Android app (package: com.spiritualinsights.app)
4. Add iOS app (bundle: com.spiritualinsights.app)
5. Download config files:
   - `google-services.json` → `android/app/`
   - `GoogleService-Info.plist` → `ios/Runner/`
6. Update `lib/firebase_options.dart` with your credentials

### Step 3: Add API Key (1 min)
1. Get key from https://makersuite.google.com/app/apikey
2. Add to `lib/services/sarthi_ai_service.dart`

## 🎮 Run the App
```bash
flutter run
```

## 📱 What You Can Do Right Now

- ✅ SignUp / Login
- ✅ See daily Gita verse
- ✅ Track Jap count (tap the circle)
- ✅ View leaderboard
- ✅ Browse books
- ✅ Chat with Sarthi AI
- ✅ Explore kids section
- ✅ Check progress stats

## 📁 File Locations

| What | Where |
|------|-------|
| Main app | `lib/main.dart` |
| Screens | `lib/screens/` |
| State | `lib/providers/` |
| Theme | `lib/config/theme.dart` |
| Firebase config | `lib/firebase_options.dart` |
| AI service | `lib/services/sarthi_ai_service.dart` |
| Constants | `lib/config/app_constants.dart` |

## 🎨 Customize

### Change Colors
Edit `lib/config/theme.dart` - Change `deepSaffron`, `earthyBrown`, etc.

### Change App Name
Edit `pubspec.yaml` - Change `name: spiritual_insights`

### Add Content
1. Go to Firebase Console
2. Add documents to `books` collection
3. Add documents to `daily_inspirations` collection

## 🐛 Troubleshooting

**App won't run?**
- Run: `flutter clean && flutter pub get`

**Flutter not found?**
- Install from: https://flutter.dev/docs/get-started/install

**Firebase error?**
- Check `firebase_options.dart` has your credentials
- Verify files are in correct locations

**Sarthi doesn't respond?**
- Check Google Generative AI API key is valid
- Check you have API quota

## 📞 Key Files to Know

1. **main.dart** - Entry point, sets up Firebase & Providers
2. **home_screen.dart** - Main dashboard after login
3. **jap_screen.dart** - Mala counter
4. **sarthi_chat.dart** - AI chatbot
5. **progress_screen.dart** - Leaderboard

## 🎯 Common Tasks

### To add a new screen:
1. Create file in `lib/screens/`
2. Import in main.dart
3. Add route to app routes

### To add new Firestore data:
1. Update model in `lib/models/`
2. Create fetch method in `lib/services/firebase_service.dart`
3. Use in provider or screen

### To modify theme:
1. Edit `lib/config/theme.dart`
2. Change colors or typography
3. Hot reload to see changes

## 📊 Database Structure

```
Firestore Database:
├── users/
│   └── {userId}
│       ├── fullName
│       ├── email
│       ├── streakCount
│       └── totalJapCount
├── jap_logs/
│   └── {docId}
│       ├── userId
│       ├── count
│       ├── mantra
│       └── date
└── books/
    └── {bookId}
        ├── title
        ├── author
        └── chapters
```

## 🎉 You're All Set!

Start app development with:
```bash
flutter run
```

For detailed setup, see: **SETUP_GUIDE.md**
For complete project info, see: **PROJECT_COMPLETE.md**

---

**Happy coding! Namaste 🙏**
