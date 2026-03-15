# 🔥 COMPLETE FIREBASE + API KEY SETUP
## For Spiritual Insights App

Your Project: **spiritual-insights-app** (ID: 746255923146)

---

## 📊 Status: Ready for Configuration

You have:
- ✅ Firebase project created
- ✅ Project ID ready
- ⏳ Apps to add
- ⏳ Services to enable
- ⏳ Credentials to collect

---

## 🎯 EXACT STEPS (20 minutes)

### PHASE 1: Enable Firebase Services (5 min)

**Go to**: https://console.firebase.google.com/project/spiritual-insights-app

#### 1️⃣ Enable Authentication
```
1. Click: Build (left menu) → Authentication
2. Click: Get Started
3. Select: Email/Password
4. Toggle: ON
5. Click: Save
```

#### 2️⃣ Enable Firestore
```
1. Click: Build → Firestore Database
2. Click: Create Database
3. Select: Start in TEST MODE
4. Choose Region: us-central1 (or closest)
5. Click: Create
```

#### 3️⃣ Enable Storage
```
1. Click: Build → Storage
2. Click: Get Started
3. Select: Start in TEST MODE
4. Choose Region: Same as Firestore
5. Click: Done
```

#### 4️⃣ Enable Cloud Messaging
```
1. Click: Build → Cloud Messaging
2. Note the Sender ID (you'll need it)
```

---

### PHASE 2: Add Android App (5 min)

**Go to**: https://console.firebase.google.com/project/spiritual-insights-app

```
1. Look for: "Add your first app"
2. Click: Android icon (or click "Add App")
3. Fill in:
   - Package name: com.spiritualinsights.app
   - Nickname: Spiritual Insights
4. Click: Register App
5. Download: google-services.json
6. Save to: C:\Users\Om Telgade\OneDrive\Desktop\spiritual_app\android\app\
7. Click: Next → Next → Continue
```

---

### PHASE 3: Add iOS App (5 min)

**Go to**: Firebase Console → Your Project

```
1. Click: Add App → iOS icon
2. Fill in:
   - Bundle ID: com.spiritualinsights.app
   - Nickname: Spiritual Insights
3. Click: Register App
4. Download: GoogleService-Info.plist
5. Save to: C:\Users\Om Telgade\OneDrive\Desktop\spiritual_app\ios\Runner\
6. Click: Next → Skip this step → Continue
```

---

### PHASE 4: Collect Credentials (3 min)

#### Get Credentials from Firebase Project Settings
```
1. Go to: Settings (gear icon) → Project Settings
2. Copy these values:
   - Project ID: spiritual-insights-app ✓
   - Project Number: 746255923146 ✓
   - Web API Key: (scroll down, under "Your web API key")
```

#### Get Android Credentials from google-services.json
```
1. Open: android/app/google-services.json
2. Find and copy:
   - "api_key" value
   - "app_id" value (looks like "1:XXX:android:XXX")
   - "project_number" value
```

#### Get iOS Credentials from GoogleService-Info.plist
```
1. Open: ios/Runner/GoogleService-Info.plist
2. Find and copy:
   - API_KEY
   - GCM_SENDER_ID
```

---

### PHASE 5: Get Google Generative AI API Key (2 min)

**Go to**: https://makersuite.google.com/app/apikey

```
1. Click: Create API Key
2. Copy the key (looks like: AIzaSy...)
3. Keep it safe
4. Don't share it publicly
```

---

## 📝 CREDENTIALS FORM

Fill in these values from steps above:

```
===== ANDROID CREDENTIALS =====
Android API Key:
[FROM google-services.json]

Android App ID:
[FROM google-services.json - format: 1:XXX:android:XXX]

Sender ID:
[746255923146]

===== iOS CREDENTIALS =====
iOS API Key:
[FROM GoogleService-Info.plist]

iOS App ID:
[FROM GoogleService-Info.plist]

===== GENERAL =====
Project ID:
spiritual-insights-app

Project Number:
746255923146

Web API Key:
[FROM Firebase Project Settings]

===== AI KEY =====
Google Generative AI Key:
[FROM makersuite.google.com - starts with AIzaSy]
```

---

## ✅ FILE PLACEMENT

After downloading files:

```
YOUR PROJECT FOLDER:
├── android/app/
│   └── google-services.json          ← Download here
├── ios/Runner/
│   └── GoogleService-Info.plist      ← Download here
├── lib/
│   ├── firebase_options.dart         ← Update with credentials
│   └── services/
│       └── sarthi_ai_service.dart    ← Update with API key
```

---

## ⚡ AUTOMATION: Tell Me Your Credentials

Once you have collected all values, either:

### Option A: Paste Credentials Here
```
Send me all values in the form above
I'll update the files automatically
You'll get ready-to-run code
```

### Option B: Do It Yourself
```
1. Update lib/firebase_options.dart
2. Update lib/services/sarthi_ai_service.dart
3. Ensure google-services.json is in android/app/
4. Ensure GoogleService-Info.plist is in ios/Runner/
```

---

## 🚀 FINAL STEP: Run the App

Once credentials are in place:

```bash
cd C:\Users\Om Telgade\OneDrive\Desktop\spiritual_app
flutter pub get
flutter run
```

---

## 🆘 COMMON ISSUES

**"Cannot find google-services.json"**
→ Make sure file is in: `android/app/google-services.json`

**"Firestore not working"**
→ Verify Firestore is ENABLED in Firebase Console

**"Sarthi AI not responding"**
→ Check API key is correct and valid at Google AI Studio

**"Authentication failed"**
→ Verify Email/Password auth is enabled

---

## ⏱️ TOTAL TIME

- Enable Services: 5 min
- Add Android App: 5 min
- Add iOS App: 5 min
- Collect Credentials: 3 min
- Get AI Key: 2 min
- **Total: 20 minutes**

---

## 📞 READY?

✅ **Complete all steps above**
✅ **Collect credentials**
✅ **Send them to me** (or update files manually)
✅ **Run `flutter run`**

**The app will be ready to use!**

---

Created: March 15, 2026
For: spiritual-insights-app
By: Your Development Assistant
