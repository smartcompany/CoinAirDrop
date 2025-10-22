# Airdrop Radar Flutter App

Mobile app for receiving verified cryptocurrency airdrop alerts.

## Features

- 📱 **Real-time Airdrop Feed**: Browse latest airdrops from major exchanges
- 🔔 **Push Notifications**: Get instant alerts for new airdrops
- 🛡️ **Risk Scoring**: Color-coded risk levels for each airdrop
- 🔍 **Smart Filters**: Filter by exchange, verification status, and risk level
- ⚙️ **Customizable Settings**: Choose exchanges and set notification preferences
- 🚨 **Scam Reporting**: Report suspicious airdrops to help the community

## Tech Stack

- **Framework**: Flutter 3.0+
- **State Management**: Provider
- **HTTP Client**: Dio & HTTP
- **Push Notifications**: Firebase Cloud Messaging
- **UI**: Material Design 3

## Setup

### 1. Install Flutter

Follow the [official Flutter installation guide](https://flutter.dev/docs/get-started/install).

### 2. Install Dependencies

```bash
cd apps/airdrop_radar
flutter pub get
```

### 3. Configure Firebase

1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Add iOS and Android apps to your Firebase project
3. Download configuration files:
   - iOS: `GoogleService-Info.plist` → `ios/Runner/`
   - Android: `google-services.json` → `android/app/`
4. Run FlutterFire CLI to generate `firebase_options.dart`:

```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase
flutterfire configure
```

### 4. Update API URL

Edit `lib/services/api_service.dart` and update the `baseUrl`:

```dart
static const String baseUrl = 'https://your-server-url.com/api';
```

For local development:
```dart
static const String baseUrl = 'http://localhost:3001/api';
```

**Note**: For Android emulator, use `http://10.0.2.2:3001/api` instead of `localhost`.

### 5. Run the App

```bash
# Check devices
flutter devices

# Run on iOS
flutter run -d ios

# Run on Android
flutter run -d android

# Build for production
flutter build apk --release  # Android
flutter build ios --release  # iOS
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── firebase_options.dart     # Firebase configuration
├── models/                   # Data models
│   ├── airdrop.dart
│   └── user_preferences.dart
├── providers/                # State management
│   ├── airdrop_provider.dart
│   └── user_preferences_provider.dart
├── screens/                  # App screens
│   ├── home_screen.dart
│   ├── detail_screen.dart
│   └── settings_screen.dart
├── services/                 # API & Services
│   ├── api_service.dart
│   └── notification_service.dart
└── widgets/                  # Reusable widgets
    ├── airdrop_card.dart
    └── filter_bar.dart
```

## Screens

### Home Screen
- Displays list of airdrops
- Filter bar for quick filtering
- Pull-to-refresh functionality
- Navigate to settings

### Detail Screen
- Full airdrop information
- Risk score visualization
- Direct link to exchange announcement
- Report scam functionality

### Settings Screen
- Select preferred exchanges
- Set max risk level
- Toggle push notifications
- View user ID and FCM token

## Configuration

### iOS Permissions

Add to `ios/Runner/Info.plist`:

```xml
<key>NSUserNotificationsUsageDescription</key>
<string>We need notification permission to alert you about new airdrops</string>
```

### Android Permissions

Permissions are already configured in `android/app/src/main/AndroidManifest.xml`.

## Firebase Cloud Messaging

### Notification Payload Format

```json
{
  "notification": {
    "title": "New Airdrop: TOKEN",
    "body": "Summary of the airdrop"
  },
  "data": {
    "airdrop_id": "uuid",
    "exchange": "binance",
    "risk_score": "30"
  }
}
```

When a user taps the notification, the app will navigate to the detail screen.

## Environment Variables

For different environments (dev/prod), you can use flavors:

```bash
# Development
flutter run --flavor dev

# Production
flutter run --flavor prod
```

## Troubleshooting

### iOS Build Issues

1. Update CocoaPods:
```bash
cd ios
pod install --repo-update
cd ..
```

2. Clean and rebuild:
```bash
flutter clean
flutter pub get
flutter run
```

### Android Build Issues

1. Check Java version (requires Java 11+):
```bash
java -version
```

2. Update Gradle:
```bash
cd android
./gradlew clean
cd ..
```

### Firebase Issues

1. Ensure `google-services.json` and `GoogleService-Info.plist` are in correct locations
2. Re-run `flutterfire configure`
3. Check Firebase Console for app registration

## Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# View coverage report
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

## Deployment

### Android (Google Play)

```bash
# Build app bundle
flutter build appbundle --release

# Upload to Play Console
# File: build/app/outputs/bundle/release/app-release.aab
```

### iOS (App Store)

```bash
# Build for iOS
flutter build ios --release

# Open in Xcode
open ios/Runner.xcworkspace

# Archive and upload from Xcode
```

## License

MIT

