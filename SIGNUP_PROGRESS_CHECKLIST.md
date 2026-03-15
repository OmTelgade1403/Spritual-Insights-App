# 📋 Signup & Data Storage - Progress Checklist

## Phase 1: Firestore Setup (BLOCKING - MUST DO FIRST)
- [ ] **1.1** Open Firebase Console: https://console.firebase.google.com
- [ ] **1.2** Select project "spiritual-insights-app"
- [ ] **1.3** Go to Firestore Database → Rules tab
- [ ] **1.4** Copy security rules from [FIRESTORE_SETUP_REQUIRED.md](FIRESTORE_SETUP_REQUIRED.md)
- [ ] **1.5** Paste rules and click "Publish"
- [ ] **1.6** Wait for "Rules updated" confirmation
- [ ] **1.7** ✅ Firestore is now ready to accept user data

## Phase 2: Test Signup Flow
- [ ] **2.1** App is currently running on emulator
- [ ] **2.2** Navigate to signup screen (or click "Don't have an account?")
- [ ] **2.3** Click "⚡ Quick Demo (Auto-fill & Sign Up)" button
- [ ] **2.4** Form auto-fills with test data (email with timestamp)
- [ ] **2.5** App shows loading spinner on "Sign Up" button
- [ ] **2.6** 🎉 Success! Congratulation dialog appears showing:
  - [ ] "Congratulations!" title
  - [ ] "Account Created Successfully!" message
  - [ ] User name and email showing
  - [ ] "Continue to Login" button

## Phase 3: Verify Data in Firebase
- [ ] **3.1** Refresh Firebase Console (or switch tabs)
- [ ] **3.2** Go to Firestore Database → "Data" tab
- [ ] **3.3** Look for "users" collection
- [ ] **3.4** Should see a document with user data:
  - [ ] `uid`: Random Firebase ID
  - [ ] `fullName`: "Demo User [timestamp]"
  - [ ] `email`: "demo[timestamp]@test.com"
  - [ ] `phoneNumber`: "9876543210"
  - [ ] `age`: 25
  - [ ] `gender`: "Other"
  - [ ] `createdAt`: Today's date/time

## Phase 4: Login Flow
- [ ] **4.1** Click "Continue to Login" button in dialog
- [ ] **4.2** Automatically redirected to login screen
- [ ] **4.3** Email field pre-filled with signup email (optional)
- [ ] **4.4** Enter same password used in signup
- [ ] **4.5** Click "Login" button
- [ ] **4.6** Login successful - redirected to home screen

## Phase 5: Home Screen & Profile
- [ ] **5.1** Home screen displays with jap counter
- [ ] **5.2** Click on profile/settings icon
- [ ] **5.3** Profile page opens showing user details:
  - [ ] Name
  - [ ] Email
  - [ ] Phone
  - [ ] Age
  - [ ] Gender
- [ ] **5.4** All data matches what was entered in signup

## Phase 6: Jap Counter (Optional - Advanced)
- [ ] **6.1** On home screen, click jap counter button
- [ ] **6.2** Counter increments (0 → 1 → 2 → ...)
- [ ] **6.3** Data saves to Firestore in "jap_logs" collection
- [ ] **6.4** Refresh Firebase to verify jap_logs are created

---

## 🎯 Current Status

**PHASE 1**: 🔴 **BLOCKING** - FIRESTORE SECURITY RULES NOT SET UP
**PHASE 2**: ⏳ Waiting for Phase 1
**PHASE 3**: ⏳ Waiting for Phase 1  
**PHASE 4**: ⏳ Waiting for Phase 1
**PHASE 5**: ⏳ Waiting for Phase 1
**PHASE 6**: ⏳ Optional

---

## ⚡ Quick Action Required

1. **Open [FIRESTORE_SETUP_REQUIRED.md](FIRESTORE_SETUP_REQUIRED.md)**
2. **Follow steps 1-4** (takes ~2 minutes)
3. **Publish the security rules**
4. **Come back and test signup!**

---

## Expected Results After Setup

✅ Signup form works end-to-end  
✅ Congratulation message shows  
✅ User data stored in Firestore  
✅ Login using signup credentials  
✅ Profile page shows saved data  
✅ Complete user journey functional  

---

**Blocker**: Firestore security rules  
**ETA to Complete**: 5 minutes after rules setup  
**Next Step**: Read FIRESTORE_SETUP_REQUIRED.md
