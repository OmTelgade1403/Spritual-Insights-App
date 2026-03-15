# 🔥 Firebase Complete Setup Guide - Spiritual Insights App

**Project**: spiritual-insights-app  
**Date**: March 16, 2026  
**Status**: Ready for Configuration

---

## ✅ STEP 1: Enable Email/Password Authentication

### In Firebase Console:

1. Go to: **https://console.firebase.google.com**
2. Select project: **spiritual-insights-app**
3. Click **Authentication** (left sidebar)
4. Click **Sign-in method** tab
5. Look for **Email/Password** in "Native providers" section
6. Click on **Email/Password**
7. Toggle the switch ✅ **Enable**
8. Optional: Enable "Email link (passwordless sign-in)" - **Leave OFF for now**
9. Click **Save**

✅ **Result**: Users can now sign up with email & password

---

## ✅ STEP 2: Enable Anonymous Authentication

### In Firebase Console:

1. Stay in **Authentication** → **Sign-in method** tab
2. Look for **Anonymous** in "Native providers" section
3. Click on **Anonymous**
4. Toggle the switch ✅ **Enable**
5. Click **Save**

✅ **Result**: Fallback authentication enabled (app works even if email fails)

---

## ✅ STEP 3: Create Firestore Database

### In Firebase Console:

1. Click **Firestore Database** (left sidebar under "Build")
   - *If you don't see it, click "Databases and storage" menu*
2. Click **Create database**
3. **Security rules**: Select **Start in test mode** ✅
4. **Location**: Choose closest to you:
   - 🇮🇳 India: `asia-south1`
   - 🇺🇸 USA: `us-central1`
   - 🇪🇺 Europe: `europe-west1`
5. Click **Create**

⏳ **Wait**: 1-2 minutes for database to initialize

✅ **Result**: Empty Firestore database created and ready

---

## ✅ STEP 4: Update Security Rules (Best Practice)

### In Firebase Console:

1. Go to **Firestore Database** → **Rules** tab
2. Replace all content with:

```json
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Allow development testing
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

3. Click **Publish**

✅ **Result**: Secure database - only authenticated users can read/write

---

## ✅ STEP 5: Verify Android Configuration

### In Firebase Console:

1. Click **Project Settings** (gear icon, top right)
2. Click **Your apps** section
3. Look for app with icon 🤖 **com.spiritualinsights.app**
4. Click it to expand
5. Scroll down to find:
   - ✅ **API Key**: `AIzaSyCSiZ2t1vVj3SgnAJiquyI4L7P7Jcvj-ew`
   - ✅ **App ID**: `1:746255923146:android:ba5163d8c74c7e96be8133`

📝 **Note**: Already in your app code! ✅

---

## ✅ STEP 6: (Optional) iOS Configuration

### Only if building for iOS:

1. In **Project Settings** → **Your apps**
2. Look for 🍎 **iOS app** (com.spiritualinsights.app)
3. Click to expand
4. Copy the **API Key** value
5. Open your code: `lib/firebase_options.dart`
6. Find line: `apiKey: 'AIzaSyD_INSERT_YOUR_IOS_API_KEY'`
7. Replace with copied value
8. Save file

---

## 📊 Database Structure (Auto-Created)

The app will automatically create these collections:

### **users** collection
```
users/
├── user123/
    ├── uid: "user123"
    ├── email: "omt@gmail.com"
    ├── fullName: "Om Telgade"
    ├── phoneNumber: "8976716067"
    ├── age: 25
    ├── gender: "Male"
    ├── createdAt: timestamp("2026-03-16...")
    ├── streakCount: 5
    ├── totalJapCount: 540
    └── avatarUrl: ""
```

### **jap_logs** collection
```
jap_logs/
├── log123/
    ├── userId: "user123"
    ├── count: 108
    ├── malaCount: 1
    ├── date: "2026-03-16"
    └── timestamp: timestamp("2026-03-16...")
```

### **books** collection
```
books/
├── bhagavad_gita/
    ├── title: "Bhagavad Gita"
    ├── author: "Vyasa"
    ├── chapters: 18
    └── content: "..."
```

### **daily_inspirations** collection
```
daily_inspirations/
├── inspiration123/
    ├── verse: "Spiritual quote here..."
    ├── date: "2026-03-16"
    └── language: "en"
```

---

## 🧪 Test the Setup

After completing steps 1-5, test your app:

### **On Android Emulator:**

1. Terminal: `cd spiritual_app && flutter run`
2. App opens on emulator
3. Click **"⚡ Quick Demo"** button
4. Wait for success message
5. Check Firebase Console in real-time:
   - **Authentication** → **Users** tab: Should see your test account
   - **Firestore Database** → **users** collection: Should see user data

### **Expected Output:**

**Console (Terminal):**
```
✅ Sign up successful for demo@test.com
✅ User profile created: user123
✅ User saved to Firestore database
👤 Auth state changed: demo@test.com
```

**Firebase Console:**
```
Users tab:
- demo@test.com (created just now)

Firestore Database:
- users/
  └── user123/
      └── (user data here)
```

---

## 🔧 Troubleshooting

### Issue: "CONFIGURATION_NOT_FOUND"
**Solution**: Make sure Email/Password auth is ENABLED in Firebase Console

### Issue: User appears in Auth but not in Firestore
**Solution**: Check Firestore security rules allow authenticated users to write

### Issue: "Permission denied" errors
**Solution**: In Firestore Rules tab, click "Allow" for test mode

### Issue: App shows "Firebase configuration incomplete"
**Solution**: This is normal - it means falling back to offline mode (will work once auth is enabled)

---

## 📋 Checklist - Before Testing

- [ ] Email/Password auth **ENABLED** in Firebase Console
- [ ] Anonymous auth **ENABLED** in Firebase Console
- [ ] Firestore Database **CREATED** (test mode or production)
- [ ] Security Rules **PUBLISHED**
- [ ] Project ID matches: `spiritual-insights-app` ✅
- [ ] Android app registered in Firebase
- [ ] `lib/firebase_options.dart` has correct API keys ✅

---

## 🚀 What Happens After Setup

Once all Firebase services are enabled:

1. **User signs up** with email & password
2. **Firebase Auth** creates user account
3. **App gets user UID** from Firebase
4. **Firestore** stores user profile with UID as document ID
5. **User can log in** next time with same email & password
6. **Data persists** in cloud across devices

---

## 📱 App Code References

- **Auth logic**: `lib/providers/auth_provider.dart`
- **Database logic**: `lib/providers/user_provider.dart`
- **Sign up screen**: `lib/screens/auth/signup_screen.dart`
- **Login screen**: `lib/screens/auth/login_screen.dart`
- **Firebase config**: `lib/firebase_options.dart`

---

## ✅ Quick Setup Time

| Step | Time | Status |
|------|------|--------|
| Enable Email/Password | 1 min | 🎯 DO THIS |
| Enable Anonymous | 1 min | 🎯 DO THIS |
| Create Firestore | 2 min | 🎯 DO THIS |
| Update Rules | 1 min | 🎯 OPTIONAL |
| Test App | 5 min | ✅ AFTER ABOVE |

**Total: ~10 minutes**

---

## 🎯 Final Verification

After completing setup, you should see:

✅ In **Authentication Users tab**:
- Your test account email
- Sign-up date & time

✅ In **Firestore Database**:
- `users` collection
- `jap_logs` collection (if you used app)

✅ In **App**:
- Sign up works without errors
- Congratulations dialog appears
- Can view profile with saved data

---

**Questions?** Check the troubleshooting section or review the error messages in the app console.

**Good luck! 🙏**
