# 🔥 COMPLETE FIREBASE SETUP GUIDE

## Your Project Details
- **Project Name**: spiritual-insights-app
- **Project ID**: spiritual-insights-app
- **Project Number**: 746255923146

---

## ✅ STEP 1: Enable Required Services

Go to: https://console.firebase.google.com/project/spiritual-insights-app/overview

### Click on each service and ENABLE:

1. **Authentication**
   - Go to: Build → Authentication
   - Click: "Get Started"
   - Enable: Email/Password
   - Enable: Phone (optional)

2. **Cloud Firestore**
   - Go to: Build → Firestore Database
   - Click: "Create Database"
   - Select: Start in **TEST MODE** (for development)
   - Region: Choose closest to you
   - Click: "Enable"

3. **Cloud Storage**
   - Go to: Build → Storage
   - Click: "Get Started"
   - Choose: TEST MODE
   - Click: "Done"

4. **Cloud Messaging**
   - Go to: Build → Cloud Messaging
   - Copy: **Sender ID** (you'll need this)

---

## ✅ STEP 2: Add Android App

1. Go to: https://console.firebase.google.com/project/spiritual-insights-app/overview
2. Click: **"Add App"** (Android icon)
3. Fill in:
   ```
   Android Package Name: com.spiritualinsights.app
   App Nickname: Spiritual Insights
   SHA-1 Certificate Fingerprint: (leave empty for now)
   ```
4. Click: **"Register App"**
5. Click: **"Download google-services.json"**
6. Save it to: `android/app/google-services.json`
7. Click: **"Next"** → **"Next"** → **"Continue"**

---

## ✅ STEP 3: Add iOS App

1. Click: **"Add App"** (iOS icon)
2. Fill in:
   ```
   iOS Bundle ID: com.spiritualinsights.app
   App Nickname: Spiritual Insights
   App Store ID: (leave empty)
   ```
3. Click: **"Register App"**
4. Click: **"Download GoogleService-Info.plist"**
5. Save it to: `ios/Runner/GoogleService-Info.plist`
6. Click: **"Next"** → **"Skip this step"** → **"Continue"**

---

## ✅ STEP 4: Get Your Credentials

Go to: https://console.firebase.google.com/project/spiritual-insights-app/settings/general

### You'll see:
- **Project ID**: spiritual-insights-app ✓
- **Project Number**: 746255923146 ✓
- **Web API Key**: (in "Your web API key section")

**Copy the Web API Key** - you'll need it.

---

## ✅ STEP 5: Get Android Credentials

1. Go to: Settings → Project Settings → Service Accounts
2. Click: **"Generate New Private Key"** (download JSON)
3. Open the downloaded JSON file
4. Find these values:
   ```json
   "project_id": "spiritual-insights-app"
   "private_key_id": "YOUR_KEY_ID"
   ```

---

## ✅ STEP 6: Create Firestore Collections

Go to: Build → Firestore Database

### Create these collections:

**Collection 1: users**
- Document ID: (Auto-generated)
- Fields:
  ```
  fullName: string
  email: string
  phoneNumber: string
  age: number
  gender: string
  streakCount: number (default: 0)
  totalJapCount: number (default: 0)
  createdAt: timestamp
  avatarUrl: string (default: "")
  ```

**Collection 2: jap_logs**
- Fields:
  ```
  userId: string
  count: number
  mantra: string
  date: timestamp
  ```

**Collection 3: books**
- Fields:
  ```
  title: string
  author: string
  category: string
  description: string
  imageUrl: string
  contentUrl: string
  chapters: array
  totalChapters: number
  ```

**Collection 4: daily_inspirations**
- Fields:
  ```
  verse: string
  devanagariText: string
  translation: string
  meaning: string
  source: string
  date: string
  ```

---

## ✅ STEP 7: Get Google Generative AI API Key

1. Go to: https://makersuite.google.com/app/apikey
2. Click: **"Create API Key"**
3. **Copy the key** (it looks like: `AIzaSy...`)
4. Keep it safe - you'll add it to the app

---

## 📝 YOUR CREDENTIALS CHECKLIST

Fill in these values after following steps above:

```
Project Details:
✓ Project ID: spiritual-insights-app
✓ Project Number: 746255923146

From Settings → General:
□ Web API Key: _______________________

From google-services.json (Android):
□ API Key: _________________________
□ App ID: ___________________________
□ Sender ID: ________________________

From GoogleService-Info.plist (iOS):
□ API Key: _________________________
□ App ID: ___________________________

From Google Generative AI:
□ API Key: __________________________
```

---

## 🔐 YOUR NEXT STEPS

Once you have all credentials:

1. **Tell me the values** or paste them
2. I'll update:
   - `lib/firebase_options.dart`
   - `lib/services/sarthi_ai_service.dart`
3. Run: `flutter run`
4. ✅ App works!

---

## 🎯 Total Time: 20 minutes

**Current Status**: 
- ✅ Project created
- ⏳ Services to enable
- ⏳ Apps to add
- ⏳ Credentials to collect

---

## 🆘 TROUBLESHOOTING

**Can't find values in google-services.json?**
- Open: `android/app/google-services.json`
- Search for: `"api_key"`
- Copy the entire value

**Can't enable Firestore?**
- It might take 1-2 minutes
- Refresh the page
- Try again

**Missing credentials?**
- Go back to Settings → General
- Scroll down to "Your web API key"
- Copy from there

---

**Ready to continue? Tell me when you have collected all the credentials!**
