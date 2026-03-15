#!/bin/bash

# 🔥 SPIRITUAL INSIGHTS APP - FIREBASE AUTO-SETUP
# This script helps verify your Firebase setup

echo "🔥 Firebase Setup Verification"
echo "=============================="
echo ""

# Check if files exist
echo "✓ Checking project structure..."

if [ -f "pubspec.yaml" ]; then
  echo "  ✅ pubspec.yaml found"
else
  echo "  ❌ pubspec.yaml not found"
fi

if [ -f "android/app/google-services.json" ]; then
  echo "  ✅ android/app/google-services.json found"
else
  echo "  ⚠️  android/app/google-services.json missing (needed)"
fi

if [ -f "ios/Runner/GoogleService-Info.plist" ]; then
  echo "  ✅ ios/Runner/GoogleService-Info.plist found"
else
  echo "  ⚠️  ios/Runner/GoogleService-Info.plist missing (needed)"
fi

if [ -f "lib/firebase_options.dart" ]; then
  echo "  ✅ lib/firebase_options.dart found"
else
  echo "  ❌ lib/firebase_options.dart not found"
fi

echo ""
echo "📋 Next Steps:"
echo "1. Add google-services.json to android/app/"
echo "2. Add GoogleService-Info.plist to ios/Runner/"
echo "3. Update lib/firebase_options.dart with credentials"
echo "4. Run: flutter pub get"
echo "5. Run: flutter run"
echo ""
echo "✨ Setup complete when all files are in place!"
