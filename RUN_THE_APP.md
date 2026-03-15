# 🎯 How to Run Your App

## 🚀 Quick Start (Android)

### **Step 1: Connect Your Device/Emulator**

**Option A: Android Emulator**
```bash
# Open Android Studio
# Click: Tools → Device Manager → Create Device → Run Device
# Or if you have a device ready:
flutter devices  # Check that emulator shows up
```

**Option B: Physical Android Phone**
1. Enable USB Debugging:
   - Settings → About Phone → tap "Build Number" 7 times
   - Back → Developer Options → Enable "USB Debugging"
2. Connect phone to computer with USB cable
3. Trust the computer when prompted
4. Run: `flutter devices` to verify

### **Step 2: Run the App**

```bash
cd c:\Users\Om Telgade\OneDrive\Desktop\spiritual_app
flutter run
```

**Or specifically:**
```bash
flutter run -d android
```

### **Step 3: Watch the Console**

You should see:
```
Launching lib/main.dart on [Device Name] in debug mode...
✅ Firebase initialized successfully
🔐 Auth state changed: No user logged in
```

Then the app loads with the Splash screen!

---

## 🧪 What to Test

### **Test 1: Sign Up** ✅
1. Wait for app to load (Splash → Login screen)
2. Click "Sign Up"
3. Fill all fields:
   - Full Name: `Test User`
   - Phone: `+919999999999`
   - Age: Select `25`
   - Gender: Select `Male`
   - Email: `test@example.com`
   - Password: `password123` (min 6 chars)
4. Click "Sign Up"
5. Watch console for:
   ```
   ✅ Sign up successful for test@example.com
   ✅ User created in database: test@example.com
   ✅ User fetched from database: test@example.com
   ```
6. App should jump to Home screen!

### **Test 2: Verify in Firebase** 🔍
1. Open: https://console.firebase.google.com
2. Select project: `spiritual-insights-app`
3. Go to: Firestore Database
4. Look at: `users` collection
5. You should see a document with your test@example.com data!

### **Test 3: Jap Mala Tracking** 📿
1. On Home screen, find the "Jap Mala" section
2. Click the counter (or tap the "+" icon)
3. Add some counts (e.g., tap 5 times for 5 counts)
4. Check console for: `✅ Jap count fetched - Today: 5, Mala: 0`
5. In Firestore, check `jap_logs` collection
6. New entries should appear with today's date!

### **Test 4: Logout & Login** 🔐
1. On Home screen, find logout/profile button
2. Click logout
3. Console shows: `✅ Sign out successful`
4. App returns to Login screen
5. Enter your email and password
6. Click "Sign In"
7. Console shows: `✅ Sign in successful for test@example.com`
8. App loads Home screen with your data!

---

## 🛠️ Useful Commands

```bash
# View connected devices
flutter devices

# Run with verbose output (helps with debugging)
flutter run -v

# Run on specific device
flutter run -d [device-id]

# Clean build and run
flutter clean
flutter pub get
flutter run

# Stop the app (in the terminal)
# Press: Ctrl + C

# Restart without rebuilding
# While app running, press: 'r' in terminal

# Hot reload
# Press: 'R' in terminal (capital R)
```

---

## 📊 Console Output Guide

### ✅ **Success Messages**
```
✅ Sign up successful for test@example.com
✅ User created in database: test@example.com
✅ User fetched from database: test@example.com
✅ Sign in successful for test@example.com
✅ Sign out successful
✅ Jap count fetched - Today: 108, Mala: 1
✅ Leaderboard fetched: 10 users
```

### ❌ **Error Messages**
```
❌ Sign in error: wrong-password - Incorrect password
❌ Sign up error: email-already-in-use - Email already registered
❌ Error creating user: [error details]
```

### 🔐 **Auth State Changes**
```
🔐 Auth state changed: test@example.com logged in
🔐 Auth state changed: No user logged in
```

---

## 🚨 If Something Goes Wrong

### **App won't start**
```bash
flutter clean
flutter pub get
flutter run
```

### **Firebase connection fails**
```
Check:
1. Internet connection is working
2. You're logged into Firebase CLI
3. google-services.json exists in android/app/
4. API key in firebase_options.dart isn't placeholder
```

### **User creation fails**
```
Possible causes:
1. Email already registered (use different email)
2. Password too weak (needs 6+ characters)
3. Network issue (check internet)
4. Firebase Auth not enabled (check Firebase console)
```

### **Data not appearing in Firestore**
```
Check:
1. User actually created (check /users collection)
2. Firestore security rules allow write (temporary: allow all)
3. Check console for error messages
4. Refresh Firestore page in browser
```

---

## 📱 First Time Setup Checklist

- [ ] Android device/emulator connected
- [ ] `flutter devices` shows your device
- [ ] App launches to Splash screen
- [ ] Splash transitions to Login screen
- [ ] Sign up works with test account
- [ ] Console shows success messages
- [ ] User appears in Firebase console
- [ ] Home screen loads with user data
- [ ] Logout works
- [ ] Login works with same credentials

---

## 🎯 Key Points

1. **First time**: App goes to Login (no user authenticated)
2. **After signup**: Automatically goes to Home screen
3. **After logout**: Returns to Login screen
4. **After login**: Goes to Home screen with data loaded
5. **Jap tracking**: Increments daily counter, logs to database
6. **Profile sync**: Real-time from Firestore

---

## 🟢 Status

Your app is ready to run!

**Just run:**
```bash
flutter run
```

**Then:**
1. Fill signup form
2. Create account
3. See your data in Firebase
4. Test the features!

---

**Happy testing!** 🎉
