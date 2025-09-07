import 'package:flutter/foundation.dart';

/// Utility to check if Firebase configuration is properly set up
class ConfigChecker {
  static void checkFirebaseConfig() {
    print('🔍 Checking Firebase Configuration...');
    
    // Check if we're in debug mode
    if (kDebugMode) {
      print('✅ Running in debug mode');
    } else {
      print('⚠️ Running in release mode');
    }
    
    // Check platform
    if (kIsWeb) {
      print('🌐 Platform: Web');
    } else {
      print('📱 Platform: Mobile/Desktop');
    }
    
    print('📋 Configuration Checklist:');
    print('1. Firebase project created: ❓ (Check Firebase Console)');
    print('2. Authentication enabled: ❓ (Check Firebase Console > Authentication)');
    print('3. Firestore enabled: ❓ (Check Firebase Console > Firestore)');
    print('4. Configuration files: ❓ (Check below)');
    
    // Note: We can't check the actual config files here as they're platform-specific
    // But we can provide guidance
    print('');
    print('📝 Required Configuration Files:');
    print('• Android: android/app/google-services.json');
    print('• iOS: ios/Runner/GoogleService-Info.plist');
    print('• Web: web/firebase-config.js');
    print('• Flutter: lib/firebase_options.dart');
    print('');
    print('🔧 Setup Steps:');
    print('1. Go to https://console.firebase.google.com');
    print('2. Create a new project');
    print('3. Enable Authentication (Email/Password)');
    print('4. Enable Firestore Database');
    print('5. Add your app and download config files');
    print('6. Replace the placeholder config files');
    print('7. Update lib/firebase_options.dart with your config');
  }
  
  static void printFirebaseOptionsTemplate() {
    print('');
    print('📄 Firebase Options Template:');
    print('''
// Replace the placeholder values in lib/firebase_options.dart:

static const FirebaseOptions web = FirebaseOptions(
  apiKey: 'YOUR_ACTUAL_API_KEY',
  appId: 'YOUR_ACTUAL_APP_ID',
  messagingSenderId: 'YOUR_ACTUAL_SENDER_ID',
  projectId: 'your-actual-project-id',
  authDomain: 'your-actual-project-id.firebaseapp.com',
  storageBucket: 'your-actual-project-id.appspot.com',
);

// Similar for android, ios, etc.
''');
  }
}
