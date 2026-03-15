# Spiritual Insights App - Development Instructions

## Project Overview
A comprehensive Flutter app for spiritual guidance with Firebase backend, featuring Jap Mala tracking, daily devotions, AI spiritual guide, and family-friendly content.

## Key Features Implemented
- Authentication system (Login/Signup)
- Jap Mala counter with progress tracking
- Leaderboard and streak system
- Books and scripture library
- Audio/Video player
- Sarthi AI assistant integration
- Kids section with stories and activities
- Notifications and reminders

## Setup Instructions

### 1. Firebase Configuration
- Visit https://console.firebase.google.com
- Create a new project named "spiritual-insights-app"
- Add Android and iOS apps
- Download configuration files:
  - Android: `google-services.json` → `android/app/`
  - iOS: `GoogleService-Info.plist` → `ios/Runner/`
- Enable these services:
  - Authentication (Email/Password)
  - Cloud Firestore
  - Cloud Storage
  - Cloud Messaging

### 2. Google Generative AI Setup
- Go to https://makersuite.google.com/app/apikey
- Create a new API key
- Add it to `lib/services/sarthi_ai_service.dart`

### 3. Dependencies
Run: `flutter pub get`

### 4. Build Android
```bash
flutter build apk --release
```

### 5. Build iOS
```bash
cd ios
pod install --repo-update
cd ..
flutter build ios --release
```

## Important Files
- `pubspec.yaml`: All dependencies
- `lib/firebase_options.dart`: Firebase configuration
- `lib/services/sarthi_ai_service.dart`: AI integration
- `lib/config/theme.dart`: App theming

## Color Scheme
- Primary: Deep Saffron (#D4A574)
- Secondary: Earthy Brown (#8B6F47)
- Accent: Gold (#FFD700)

## Database Schema (Firestore)
- `users/{uid}`: User profiles
- `jap_logs/{docId}`: Daily jap records
- `books/{bookId}`: Scripture content
- `daily_inspirations/{docId}`: Daily verses

## Testing
```bash
flutter test
```

## API Integration Notes
- Sarthi AI uses Google's Generative AI (Gemini)
- All Firebase operations are async with error handling
- Notifications require platform-specific permissions

## Common Issues & Solutions

### Issue: Firebase connection fails
**Solution**: Verify Firebase options in `firebase_options.dart` match your project

### Issue: Notifications not working
**Solution**: Check Android/iOS permissions in manifest files

### Issue: Sarthi AI not responding
**Solution**: Ensure Google Generative AI API key is valid and has quota

## next Steps for Deployment
1. Configure proper error handling for production
2. Add analytics tracking
3. Set up CI/CD pipeline
4. Complete Firestore security rules
5. Add comprehensive testing
6. Prepare app store listings
