# 🔑 API Keys - Where to Add Them

## Your Firebase Project
- **Project ID**: `spiritual-insights-app`
- **Project Number**: `746255923146`
- **Storage Bucket**: `spiritual-insights-app.appspot.com`

---

## 📝 Step-by-Step to Get API Keys

### **For Android API Key:**

1. Go to: https://console.firebase.google.com
2. Select your project: `spiritual-insights-app`
3. Click ⚙️ Settings (top left)
4. Select "Project settings"
5. Click "Android" tab (or add Android app if not done)
6. In the "SHA-1 fingerprint" section, click "Add fingerprint" and generate one
7. Go to "Service accounts" tab
8. Look for "Android API Key" or under "API keys" section
9. Copy the Android API key that looks like: `AIzaSyD...` (starts with AIzaSy)
10. Also take note of the **App ID** in format `1:xxx:android:xxx`

### **For iOS API Key:**

1. Same console, click "iOS" tab (or add iOS app if not done)
2. Copy the iOS API key (should look similar)
3. Take note of the **App ID** in format `1:xxx:ios:xxx`

### **For Google Generative AI (Gemini/Sarthi AI):**

1. Go to: https://makersuite.google.com/app/apikey
2. Click "Create API Key" (or use existing)
3. Copy the API key
4. This enables the Sarthi AI chatbot feature

---

## 📄 File: `lib/firebase_options.dart`

Replace the placeholder values with your actual keys:

```dart
// CURRENT (with placeholders):
static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'AIzaSyD_INSERT_YOUR_ANDROID_API_KEY',  // ← Replace this
  appId: '1:1234567890:android:INSERT_YOUR_APP_ID',  // ← Replace this
  messagingSenderId: '746255923146',  // Already filled
  // ... rest remains same
);

// SHOULD BE (with real keys):
static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'AIzaSyDa1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6q7r8s9t0u',  // Your actual key
  appId: '1:746255923146:android:abc123def456ghi789jkl',  // Your actual app ID
  messagingSenderId: '746255923146',  // Same for both
  // ... rest remains same
);
```

---

## 📄 File: `lib/services/sarthi_ai_service.dart`

Replace the Gemini API key:

```dart
// CURRENT (placeholder):
static const String apiKey = 'ENTER_YOUR_GOOGLE_GENERATIVE_AI_KEY';

// SHOULD BE (real key):
static const String apiKey = 'AIzaSyDa1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6q7r8s9t0u';
```

---

## ✅ Checklist to Complete Setup

- [ ] Created Firebase project `spiritual-insights-app`
- [ ] Added Android app to Firebase project
- [ ] Added iOS app to Firebase project
- [ ] Downloaded `google-services.json` to `android/app/`
- [ ] Downloaded `GoogleService-Info.plist` to `ios/Runner/`
- [ ] Got Android API Key from Firebase console
- [ ] Got iOS API Key from Firebase console
- [ ] Updated `android` section in `firebase_options.dart`
- [ ] Updated `ios` section in `firebase_options.dart`
- [ ] Got Google Generative AI API key from makersuite.google.com
- [ ] Updated `sarthi_ai_service.dart` with Gemini API key
- [ ] Run `flutter pub get`
- [ ] Run `flutter run` to test app
- [ ] Created test account via sign up
- [ ] Verified user appears in Firestore console
- [ ] Tested login with created account

---

## 🧪 Quick Test After Adding Keys

```bash
# 1. Install dependencies
flutter pub get

# 2. Run app on device/emulator
flutter run

# 3. Watch console for:
✅ Sign up successful for test@example.com
✅ User created in database: test@example.com
✅ User fetched from database: test@example.com

# 4. Watch for this in Firestore console:
- New document in /users/{uid} collection
- Contains your entered name, email, phone, etc.
```

---

## 📊 Current API Configuration Keys

### Android (_currently has placeholders_):
```
apiKey: AIzaSyD_INSERT_YOUR_ANDROID_API_KEY
appId: 1:746255923146:android:INSERT_YOUR_APP_ID
messagingSenderId: 746255923146
projectId: spiritual-insights-app
storageBucket: spiritual-insights-app.appspot.com
```

### iOS (_currently has placeholders_):
```
apiKey: AIzaSyD_INSERT_YOUR_IOS_API_KEY
appId: 1:746255923146:ios:INSERT_YOUR_APP_ID
messagingSenderId: 746255923146
projectId: spiritual-insights-app
storageBucket: spiritual-insights-app.appspot.com
```

### Sarthi AI (_currently placeholder_):
```
apiKey: ENTER_YOUR_GOOGLE_GENERATIVE_AI_KEY
```

---

## 🎯 What Works Now (Before Adding Keys)?

✅ **Complete UI** - All screens render perfectly
✅ **Authentication Logic** - Sign up/login code ready
✅ **Database Queries** - All read/write operations coded
✅ **State Management** - Providers fully implemented
✅ **Error Handling** - Robust error management
✅ **Logging** - Console shows what's happening

❌ **What Won't Work** - Firebase connection (needs real keys)

---

## 🚀 After Adding Keys

When you replace the placeholder API keys:

1. Firebase authentication will work → Can sign up/login
2. Firestore will connect → Can save/load user data
3. Jap tracking will persist → Count saves to database
4. Books library loads → From Firestore
5. Daily inspirations appear → From database
6. Sarthi AI responds → Using Gemini AI
7. Leaderboard works → Real user rankings
8. Reading progress saves → Persists across sessions

---

## 📚 Reference Files

| File | Purpose |
|------|---------|
| `firebase_options.dart` | Android/iOS Firebase config |
| `sarthi_ai_service.dart` | Gemini AI configuration |
| `pubspec.yaml` | Dependencies list |
| `auth_provider.dart` | Authentication implementation |
| `user_provider.dart` | User database operations |
| `jap_provider.dart` | Jap tracking implementation |
| `firebase_service.dart` | General database operations |

---

## 🆘 Common Issues When Adding Keys

| Issue | Solution |
|-------|----------|
| App crashes on launch | Keys are invalid - verify format |
| "Missing google-services.json" | Must be in `android/app/google-services.json` |
| "Missing GoogleService-Info.plist" | Must be in `ios/Runner/GoogleService-Info.plist` |
| "Invalid API Key" | Copy full key, no extra spaces |
| "Firestore rules deny access" | Update rules in Firebase console |
| "User not found after login" | User document not created - check Firestore |

---

## 💡 Pro Tips

1. **Test with dummy account first**: Create test account before sharing with others
2. **Watch console logs**: They show exactly what's happening
3. **Check Firestore console**: Verify data actually saves there
4. **Keep keys secret**: Never commit them to git (use .gitignore)
5. **Use environment variables**: Better than storing keys in code (advanced)

---

**Next Step**: Get your API keys from Firebase console and update the files listed above, then run `flutter run` to test!
