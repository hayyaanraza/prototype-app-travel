# Firebase Setup Instructions for Travel Safe

## Overview
Your Flutter project has been configured with Firebase dependencies and basic setup. To complete the Firebase integration, you need to:

1. Create a Firebase project
2. Configure Firebase for your platforms
3. Update the configuration files with your actual Firebase project details

## Steps to Complete Firebase Setup

### 1. Create a Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Create a project" or "Add project"
3. Enter project name: `travel-safe` (or your preferred name)
4. Enable Google Analytics (optional)
5. Click "Create project"

### 2. Configure Android
1. In Firebase Console, click "Add app" and select Android
2. Enter package name: `com.example.travel_safe`
3. Download the `google-services.json` file
4. Replace the placeholder file at `android/app/google-services.json` with your downloaded file

### 3. Configure iOS
1. In Firebase Console, click "Add app" and select iOS
2. Enter bundle ID: `com.example.travelSafe`
3. Download the `GoogleService-Info.plist` file
4. Replace the placeholder file at `ios/Runner/GoogleService-Info.plist` with your downloaded file

### 4. Configure Web
1. In Firebase Console, click "Add app" and select Web
2. Register your app with a nickname
3. Copy the Firebase configuration object
4. Update `web/firebase-config.js` with your actual configuration

### 5. Update Firebase Options
1. Run `flutterfire configure` in your project directory (if you have FlutterFire CLI installed)
2. Or manually update `lib/firebase_options.dart` with your actual Firebase configuration

### 6. Enable Authentication
1. In Firebase Console, go to Authentication > Sign-in method
2. Enable "Email/Password" provider
3. Optionally enable other providers (Google, Apple, etc.)

### 7. Enable Firestore
1. In Firebase Console, go to Firestore Database
2. Click "Create database"
3. Choose "Start in test mode" for development
4. Select a location for your database

## Current Configuration Files

The following files contain placeholder values that need to be replaced:

- `android/app/google-services.json` - Android configuration
- `ios/Runner/GoogleService-Info.plist` - iOS configuration  
- `web/firebase-config.js` - Web configuration
- `lib/firebase_options.dart` - Cross-platform configuration

## Testing the Setup

Once you've updated the configuration files with your actual Firebase project details:

1. Run `flutter pub get` to ensure all dependencies are installed
2. Run `flutter run` to test the app
3. The app should show a login screen where you can test authentication
4. After signing in, you'll see a home screen confirming Firebase is connected

## Firebase Services Included

- **Firebase Core**: Basic Firebase functionality
- **Firebase Authentication**: User sign-in/sign-up
- **Cloud Firestore**: NoSQL database for storing data

## Next Steps

After completing the Firebase setup, you can:

1. Add more Firebase services (Storage, Analytics, etc.)
2. Implement user profile management
3. Add data persistence with Firestore
4. Implement real-time features
5. Add push notifications

## Troubleshooting

- Make sure all configuration files are properly placed
- Check that package names and bundle IDs match your Firebase project
- Verify that Firebase services are enabled in the Firebase Console
- Check the console for any error messages during app startup
