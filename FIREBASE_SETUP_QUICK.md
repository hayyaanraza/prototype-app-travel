# Quick Firebase Setup Guide

## 🚨 The registration issue is likely due to Firebase not being properly configured.

## Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Create a project" or "Add project"
3. Enter project name: `travel-safe` (or any name you prefer)
4. Enable Google Analytics (optional)
5. Click "Create project"

## Step 2: Enable Authentication

1. In your Firebase project, go to **Authentication** > **Sign-in method**
2. Click on **Email/Password**
3. Toggle **Enable** to ON
4. Click **Save**

## Step 3: Enable Firestore Database

1. Go to **Firestore Database**
2. Click **Create database**
3. Choose **Start in test mode** (for development)
4. Select a location (choose closest to you)
5. Click **Create database**

## Step 4: Add Your App

### For Android:
1. Click **Add app** > **Android**
2. Enter package name: `com.example.travel_safe`
3. Download `google-services.json`
4. Replace `android/app/google-services.json` with your downloaded file

### For Web:
1. Click **Add app** > **Web**
2. Register your app with a nickname
3. Copy the Firebase configuration
4. Update `web/firebase-config.js` with your actual config

## Step 5: Update Firebase Options

1. Go to **Project Settings** (gear icon)
2. Scroll down to **Your apps**
3. Copy the configuration values
4. Update `lib/firebase_options.dart` with your actual values:

```dart
static const FirebaseOptions web = FirebaseOptions(
  apiKey: 'YOUR_ACTUAL_API_KEY',
  appId: 'YOUR_ACTUAL_APP_ID',
  messagingSenderId: 'YOUR_ACTUAL_SENDER_ID',
  projectId: 'your-actual-project-id',
  authDomain: 'your-actual-project-id.firebaseapp.com',
  storageBucket: 'your-actual-project-id.appspot.com',
);
```

## Step 6: Test the Setup

1. Run the app: `flutter run`
2. Check the console output for Firebase initialization messages
3. Try to register with any email/password
4. Check the console for detailed error messages

## Common Issues:

### Issue 1: "Firebase connection failed"
- **Solution**: Check if you've enabled Authentication and Firestore in Firebase Console

### Issue 2: "Invalid API key"
- **Solution**: Make sure you've updated `firebase_options.dart` with your actual API key

### Issue 3: "Project not found"
- **Solution**: Check your project ID in `firebase_options.dart`

### Issue 4: "Permission denied"
- **Solution**: Make sure Firestore rules allow read/write (test mode should work)

## Quick Test:

After setup, you should see these messages in the console:
```
✅ Firebase Core initialized successfully
✅ Firebase Auth instance created
✅ Firestore instance created
✅ Firestore write successful
```

If you see any ❌ messages, that's where the problem is!

## Still Having Issues?

1. Check the console output for specific error messages
2. Verify all configuration files are in place
3. Make sure you're connected to the internet
4. Try running `flutter clean` and `flutter pub get`

The app will now show detailed error messages to help you debug the issue!
