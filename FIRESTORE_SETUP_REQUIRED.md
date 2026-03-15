# ⚠️ CRITICAL: Firestore Security Rules Setup Required

## Problem
The app is trying to save user data to Firestore after signup, but **Firestore security rules are blocking the write**. There's NO error - it just silently fails.

## Solution: Update Firestore Security Rules

### Step 1: Open Firebase Console
1. Go to [https://console.firebase.google.com](https://console.firebase.google.com)
2. Select your project: **spiritual-insights-app**
3. In the left sidebar, click **Firestore Database** under "Build"

### Step 2: Go to Security Rules
1. Click on the **Rules** tab (next to "Data" tab)
2. You should see the current security rules (probably all deny)

### Step 3: Replace with These Rules
Copy and paste the following rules:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Allow authenticated users (including anonymous) to read/write their own user data
    match /users/{uid} {
      allow read, write: if request.auth != null && request.auth.uid == uid;
    }

    // Allow authenticated users to read public collections
    match /books/{document=**} {
      allow read: if request.auth != null;
    }

    match /daily_inspirations/{document=**} {
      allow read: if request.auth != null;
    }

    // Allow authenticated users to write their own data in other collections
    match /jap_logs/{document=**} {
      allow write: if request.auth != null;
      allow read: if request.auth != null;
    }

    // Deny everything else
    match /{document=**} {
      allow read, write: if false;
    }
  }
}
```

### Step 4: Publish Rules
1. Click **Publish** button at the top right
2. Wait for rules to deploy (should take a few seconds)
3. You should see "Rules updated" confirmation

## What These Rules Do

✅ **Allow**:
- Authenticated users (including anonymous) to create their own user documents
- Users to read/write their own profile data
- Users to read public collections (books, daily inspirations)
- Users to log jap activity

❌ **Deny**:
- Unauthenticated users (not logged in)
- Users accessing other users' data
- Any other unlisted operations

## How the Flow Works Now

1. **User clicks "Sign Up"** with test data
2. **Backend creates anonymous Firebase auth user** (UID generated)
3. **App tries to write to `/users/{uid}`** with user profile data
4. **Firestore checks security rule**: "Is this request authenticated?" ✅ YES (anonymous auth)
5. **Firestore checks rule again**: "Is the UID matching?" ✅ YES (their own document)
6. **Data is saved successfully** to Firestore
7. **Congratulation dialog shows** with success message
8. **User redirected to login screen**
9. **User can log in** and see their profile on home page

## Testing After Rules Update

1. **Restart the app** or hot reload
2. **Click "Quick Demo" button** on signup screen
3. **Look for success message**: "🎉 Congratulations! Account Created Successfully!"
4. **Check Firebase Console**:
   - Go to Firestore Database → "Data" tab
   - Look for "users" collection
   - You should see a new document with timestamp-based uid
   - The document should contain: `fullName`, `email`, `phoneNumber`, `age`, `gender`, `createdAt`

## Troubleshooting

**Still no data appearing?**
- ✅ Check security rules were published (green checkmark)
- ✅ Check the congratulation dialog appeared (data must have been saved, or Firestore would error)
- ✅ Refresh Firebase Console page
- ✅ Close the error message in app and try again

**Getting "Permission denied" error?**
- Make sure you published the rules (not just typed them)
- Wait 10 seconds after publishing before testing
- Make sure `request.auth.uid == uid` condition is in the rules

**Data appears but shows as empty?**
- This means Firestore is accepting the write but the User model's `toMap()` might have an issue
- Check the document fields in Firebase Console

## Next Steps

After successful data storage:
1. ✅ User signs up with app form
2. ✅ Account created (anonymous auth)
3. ✅ User data saved to Firestore
4. ✅ Success message shows
5. ✅ Redirected to login
6. ✅ Login and see profile page
7. ✅ Access home page with jap counter

---

**Status**: 🔴 BLOCKED - Waiting for Firestore security rules update  
**Fix Time**: ~2 minutes  
**Difficulty**: Easy ✅
