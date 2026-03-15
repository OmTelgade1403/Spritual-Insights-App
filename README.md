# 🙏 Spiritual Insights - Flutter App

A comprehensive spiritual guidance application built with Flutter and Firebase, featuring daily devotions, Jap Mala tracking, books & scriptures, and an AI spiritual guide named "Sarthi".

## 🎨 Features

### Core Features
- **🙏 Daily Inspiration**: Bhagavad Gita verses with meanings and translations
- **📿 Jap Mala Counter**: Track daily mantra repetitions with customizable goals
- **🏆 Leaderboard**: Global leaderboard based on Jap counts and streaks
- **🔥 Streak Tracking**: Encourage daily practice with streak counts
- **📚 Books & Parayan**: Access to spiritual texts (Gita, Ramayana, Puranas)
- **🎬 Audio & Video**: Curated meditation, bhajans, and spiritual content
- **🤖 Sarthi AI**: Intelligent spiritual guide powered by Google Generative AI
- **🧸 Kids Section**: Stories, coloring books, and age-appropriate content
- **✅ Daily Checklist**: Track spiritual practices with reminders
- **🔔 Smart Notifications**: Scheduled reminders for meditation and jap

### Technical Features
- **Firebase Authentication**: Secure email/password and phone authentication
- **Cloud Firestore**: Real-time database for users, jap logs, and content
- **Firebase Messaging**: Push notifications and alarms
- **Cross-Platform**: iOS and Android support
- **State Management**: Provider pattern for efficient state handling
- **Local Notifications**: Scheduled notifications for spiritual practices

## 📱 App Structure

```
spiritual_app/
├── lib/
│   ├── main.dart
│   ├── config/
│   │   └── theme.dart
│   ├── models/
│   │   ├── user_model.dart
│   │   ├── jap_log_model.dart
│   │   └── content_model.dart
│   ├── providers/
│   │   ├── auth_provider.dart
│   │   ├── jap_provider.dart
│   │   └── user_provider.dart
│   ├── screens/
│   │   ├── splash_screen.dart
│   │   ├── auth/
│   │   │   ├── login_screen.dart
│   │   │   └── signup_screen.dart
│   │   ├── home/
│   │   │   ├── home_screen.dart
│   │   │   └── widgets/
│   │   ├── jap_mala/
│   │   │   └── jap_screen.dart
│   │   ├── books/
│   │   │   └── books_screen.dart
│   │   ├── media/
│   │   │   └── media_screen.dart
│   │   ├── sarthi_ai/
│   │   │   └── sarthi_chat.dart
│   │   ├── kids/
│   │   │   └── kids_section.dart
│   │   └── progress/
│   │       └── progress_screen.dart
│   └── services/
│       ├── sarthi_ai_service.dart
│       ├── notification_service.dart
│       └── firebase_service.dart
├── android/
├── ios/
└── pubspec.yaml
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.0.0 or higher
- Android SDK or Xcode
- Firebase project setup
- Google Generative AI API key

### Installation

1. **Clone the repository**
```bash
git clone <repository-url>
cd spiritual_app
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Firebase Setup**
   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com)
   - Add Android and iOS apps to your Firebase project
   - Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Place them in the appropriate directories

4. **Configure Firebase Options**
   - Update `lib/firebase_options.dart` with your Firebase credentials:
   ```dart
   static const FirebaseOptions android = FirebaseOptions(
     apiKey: 'YOUR_ANDROID_API_KEY',
     appId: '1:YOUR_PROJECT:android:YOUR_APP_ID',
     messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
     projectId: 'your-project-id',
     storageBucket: 'your-project-id.appspot.com',
   );
   ```

5. **Add Google Generative AI Key**
   - Get your API key from [Google AI Studio](https://makersuite.google.com/app/apikey)
   - Update `lib/services/sarthi_ai_service.dart`:
   ```dart
   final String apiKey = 'YOUR_GOOGLE_GENERATIVE_AI_API_KEY';
   ```

6. **Run the app**
```bash
flutter run
```

## 🎨 UI/UX Theme

### Color Palette
- **Primary**: Deep Saffron (#D4A574) - Bhagwa
- **Secondary**: Earthy Brown (#8B6F47) - Rudraksha
- **Accent**: Gold (#FFD700)
- **Background**: Calm White (#FAF9F6)
- **Text**: Dark Spirit Blue (#1A2E4A)

### Typography
- **UI Text**: Poppins font (modern, readable)
- **Verses & Sanskrit**: Tiro Devanagari font
- **Headlines**: Bold Poppins with various sizes

## 🔧 Configuration

### Firestore Database Structure
```
users/
├── {uid}/
│   ├── fullName: string
│   ├── email: string
│   ├── phoneNumber: string
│   ├── age: number
│   ├── gender: string
│   ├── streakCount: number
│   ├── totalJapCount: number
│   └── createdAt: timestamp

jap_logs/
├── {docId}/
│   ├── userId: string
│   ├── count: number
│   ├── mantra: string
│   └── date: timestamp

books/
├── {bookId}/
│   ├── title: string
│   ├── author: string
│   ├── category: string
│   ├── imageUrl: string
│   ├── contentUrl: string
│   └── chapters: array

daily_inspirations/
├── {docId}/
│   ├── verse: string
│   ├── devanagariText: string
│   ├── translation: string
│   ├── meaning: string
│   ├── source: string
│   └── date: string
```

### Android Manifest Permissions
Add to `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
<uses-permission android:name="android.permission.SCHEDULE_EXACT_ALARM" />
```

## 🤖 Sarthi AI Assistant

Sarthi is an intelligent spiritual guide powered by Google's Generative AI model. It:
- Provides answers rooted in Hindu philosophy and Bhagavad Gita wisdom
- Adapts communication style based on user age
- Relates modern problems to timeless spiritual teachings
- Encourages daily spiritual practices through encouraging dialogue

### System Prompt
Sarthi operates with the following principle:
> "You are Sarthi, an AI spiritual guide embodying the wisdom and compassion of Lord Krishna. Address users with gentleness, offer practical spiritual advice, and always end with an encouraging blessing."

## 📊 Firebase Setup Guide

### Authentication
- Enable Email/Password authentication in Firebase Console
- For production, consider adding Google Sign-In

### Real-time Database Security Rules
```json
{
  "rules": {
    "users": {
      "$uid": {
        ".read": "$uid === auth.uid",
        ".write": "$uid === auth.uid"
      }
    },
    "jap_logs": {
      "$docId": {
        ".read": "root.child('users').child(data.child('userId').val()).child('uid').val() === auth.uid",
        ".write": "data.child('userId').val() === auth.uid"
      }
    }
  }
}
```

## 🛠️ Development Roadmap

- [ ] Backend API for Sarthi AI integration
- [ ] Advanced analytics and progress tracking
- [ ] Social features (social leaderboard)
- [ ] Integration with health apps for streak tracking
- [ ] Audio player with offline support
- [ ] PDF reader for scriptures
- [ ] Multi-language support (Hindi, Sanskrit, English)
- [ ] Desktop/Web version
- [ ] Watch app for quick jap tracking

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 📧 Support

For support and feedback, please contact: support@spiritualinsights.app

## 🙏 Acknowledgments

- Inspired by spiritual practices from Hindu philosophy
- Built with Flutter and Google's Generative AI
- Icons and design guided by modern spiritual aesthetics

---

**May this app help you on your spiritual journey. Namaste 🙏**
