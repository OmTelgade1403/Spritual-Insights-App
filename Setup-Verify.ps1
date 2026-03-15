# Firebase Setup Verification Script (PowerShell)
# For Windows users

Write-Host "🔥 Firebase Setup Verification" -ForegroundColor Cyan
Write-Host "==============================" -ForegroundColor Cyan
Write-Host ""

# Check project files
Write-Host "✓ Checking project structure..." -ForegroundColor Green

if (Test-Path "pubspec.yaml") {
    Write-Host "  ✅ pubspec.yaml found" -ForegroundColor Green
} else {
    Write-Host "  ❌ pubspec.yaml not found" -ForegroundColor Red
}

if (Test-Path "android/app/google-services.json") {
    Write-Host "  ✅ android/app/google-services.json found" -ForegroundColor Green
} else {
    Write-Host "  ⚠️  android/app/google-services.json missing" -ForegroundColor Yellow
}

if (Test-Path "ios/Runner/GoogleService-Info.plist") {
    Write-Host "  ✅ ios/Runner/GoogleService-Info.plist found" -ForegroundColor Green
} else {
    Write-Host "  ⚠️  ios/Runner/GoogleService-Info.plist missing" -ForegroundColor Yellow
}

if (Test-Path "lib/firebase_options.dart") {
    Write-Host "  ✅ lib/firebase_options.dart found" -ForegroundColor Green
} else {
    Write-Host "  ❌ lib/firebase_options.dart not found" -ForegroundColor Red
}

if (Test-Path "lib/services/sarthi_ai_service.dart") {
    Write-Host "  ✅ lib/services/sarthi_ai_service.dart found" -ForegroundColor Green
} else {
    Write-Host "  ❌ lib/services/sarthi_ai_service.dart not found" -ForegroundColor Red
}

Write-Host ""
Write-Host "📋 FIREBASE SETUP CHECKLIST:" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. ☐ Download google-services.json from Firebase" -ForegroundColor White
Write-Host "   → Save to: android/app/google-services.json" -ForegroundColor Gray
Write-Host ""
Write-Host "2. ☐ Download GoogleService-Info.plist from Firebase" -ForegroundColor White
Write-Host "   → Save to: ios/Runner/GoogleService-Info.plist" -ForegroundColor Gray
Write-Host ""
Write-Host "3. ☐ Update firebase_options.dart with credentials" -ForegroundColor White
Write-Host "   → File: lib/firebase_options.dart" -ForegroundColor Gray
Write-Host ""
Write-Host "4. ☐ Update sarthi_ai_service.dart with API key" -ForegroundColor White
Write-Host "   → File: lib/services/sarthi_ai_service.dart" -ForegroundColor Gray
Write-Host ""
Write-Host "5. ☐ Run: flutter pub get" -ForegroundColor White
Write-Host ""
Write-Host "6. ☐ Run: flutter run" -ForegroundColor White
Write-Host ""
Write-Host "✨ All done when you see the app running!" -ForegroundColor Green
