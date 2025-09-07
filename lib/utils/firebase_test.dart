import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Utility class to test Firebase connection and configuration
class FirebaseTest {
  static Future<bool> testFirebaseConnection() async {
    try {
      // Test Firebase Core
      print('Testing Firebase Core...');
      await Firebase.initializeApp();
      print('✅ Firebase Core initialized successfully');

      // Test Firebase Auth
      print('Testing Firebase Auth...');
      final auth = FirebaseAuth.instance;
      print('✅ Firebase Auth instance created');

      // Test Firestore
      print('Testing Firestore...');
      final firestore = FirebaseFirestore.instance;
      print('✅ Firestore instance created');

      // Test a simple write operation
      print('Testing Firestore write...');
      await firestore.collection('test').doc('test').set({
        'message': 'Hello from Flutter!',
        'timestamp': FieldValue.serverTimestamp(),
      });
      print('✅ Firestore write successful');

      // Clean up test document
      await firestore.collection('test').doc('test').delete();
      print('✅ Test cleanup successful');

      return true;
    } catch (e) {
      print('❌ Firebase test failed: $e');
      return false;
    }
  }

  static Future<bool> testUserRegistration(String email, String password) async {
    try {
      print('Testing user registration...');
      final auth = FirebaseAuth.instance;
      
      // Try to create a user
      final userCredential = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      print('✅ User registration successful: ${userCredential.user?.uid}');
      
      // Clean up - delete the test user
      await userCredential.user?.delete();
      print('✅ Test user cleaned up');
      
      return true;
    } catch (e) {
      print('❌ User registration test failed: $e');
      return false;
    }
  }
}
