# iOS Configuration for Spiritual Insights

## Permissions Required

Add these permissions to `ios/Runner/Info.plist`:

```xml
<key>NSLocalNetworkUsageDescription</key>
<string>Spiritual Insights uses local network service to sync your data</string>
<key>NSBonjourServiceTypes</key>
<array>
    <string>_http._tcp</string>
</array>
<key>UIBackgroundModes</key>
<array>
    <string>fetch</string>
    <string>remote-notification</string>
</array>
```

## Build Configuration

Run the following commands:

```bash
cd ios
pod install --repo-update
cd ..
flutter run
```

## Certificate Configuration

Ensure you have valid code signing certificates configured in Xcode.
