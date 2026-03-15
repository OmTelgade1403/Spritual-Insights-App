# 📋 CREDENTIALS TEMPLATE

## Complete this form after Firebase setup and paste values here

### Step 1: From Firebase Console - Project Settings

Go to: https://console.firebase.google.com/project/spiritual-insights-app/settings/general

```
Project ID:
spiritual-insights-app

Project Number:
746255923146

Web API Key:
[PASTE HERE - Find in "Your web API key" section]
```

---

### Step 2: From google-services.json (Android App)

Open: `android/app/google-services.json`

Find and copy these values:

```
Android API Key:
[Find "api_key" value in the JSON]

Android App ID:
[Find "app_id" value, format: "1:XXX:android:XXX"]

Sender ID:
[Find "project_number" value]

Firebase URL:
firebase-installations-app.firebaseio.com
```

---

### Step 3: From GoogleService-Info.plist (iOS App)

Open: `ios/Runner/GoogleService-Info.plist`

Values should match Android, but verify:

```
iOS API Key:
[Should be listed in the plist file]

iOS App ID:
[Should be listed in the plist file]
```

---

### Step 4: From Google Generative AI

Go to: https://makersuite.google.com/app/apikey

```
Google Generative AI Key:
[CREATE and COPY the key - starts with "AIzaSy"]
```

---

## 📝 COMPLETE THIS & SEND BACK

Once you have all values above, provide them in this format:

```
CREDENTIALS READY:

Android API Key: ________________
Android App ID: ________________
Sender ID: ________________
iOS API Key: ________________
iOS App ID: ________________
Web API Key: ________________
Google Generative AI Key: ________________
```

**Then I'll update all the files automatically for you!**

---

## ✅ Quick Checklist

- [ ] Enable Authentication
- [ ] Enable Firestore
- [ ] Enable Storage
- [ ] Enable Cloud Messaging
- [ ] Add Android App → Download google-services.json
- [ ] Add iOS App → Download GoogleService-Info.plist
- [ ] Get Web API Key
- [ ] Get Google Generative AI Key
- [ ] Collect all values
- [ ] Send to me

**Time needed: ~15 minutes**
