import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';
import '../models/tourist.dart';
import '../models/alert.dart';
import '../models/location_data.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get current user
  User? get currentUser => _auth.currentUser;

  // Auth state changes stream
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Sign in with email and password
  Future<UserCredential?> signInWithEmailAndPassword(
      String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result;
    } on FirebaseAuthException catch (e) {
      print('Sign in error: ${e.message}');
      return null;
    }
  }

  // Create user with email and password
  Future<UserCredential?> createUserWithEmailAndPassword(
      String email, String password) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result;
    } on FirebaseAuthException catch (e) {
      print('Create user error: ${e.message}');
      return null;
    }
  }

  // Sign out
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Add data to Firestore
  Future<void> addData(String collection, Map<String, dynamic> data) async {
    try {
      await _firestore.collection(collection).add(data);
    } catch (e) {
      print('Error adding data: $e');
    }
  }

  // Get data from Firestore
  Stream<QuerySnapshot> getData(String collection) {
    return _firestore.collection(collection).snapshots();
  }

  // Update data in Firestore
  Future<void> updateData(String collection, String docId, Map<String, dynamic> data) async {
    try {
      await _firestore.collection(collection).doc(docId).update(data);
    } catch (e) {
      print('Error updating data: $e');
    }
  }

  // Delete data from Firestore
  Future<void> deleteData(String collection, String docId) async {
    try {
      await _firestore.collection(collection).doc(docId).delete();
    } catch (e) {
      print('Error deleting data: $e');
    }
  }

  // Generate mock blockchain hash
  String _generateBlockchainHash(String userId, DateTime timestamp) {
    final input = '$userId${timestamp.millisecondsSinceEpoch}';
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  // Create tourist profile with KYC details
  Future<Tourist?> createTouristProfile({
    required String email,
    required String fullName,
    required String phoneNumber,
    required String idNumber,
    required String idType,
    required String tripItinerary,
    required List<String> emergencyContacts,
    required LocationData location,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return null;

      final now = DateTime.now();
      final touristId = _generateBlockchainHash(user.uid, now);

      final tourist = Tourist(
        id: touristId,
        userId: user.uid,
        email: email,
        fullName: fullName,
        phoneNumber: phoneNumber,
        idNumber: idNumber,
        idType: idType,
        tripItinerary: tripItinerary,
        emergencyContacts: emergencyContacts,
        location: location,
        createdAt: now,
        lastUpdated: now,
      );

      await _firestore.collection('tourists').doc(touristId).set(tourist.toMap());
      return tourist;
    } catch (e) {
      print('Error creating tourist profile: $e');
      return null;
    }
  }

  // Get tourist profile by user ID
  Future<Tourist?> getTouristProfile(String userId) async {
    try {
      final querySnapshot = await _firestore
          .collection('tourists')
          .where('userId', isEqualTo: userId)
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        return Tourist.fromDocument(querySnapshot.docs.first);
      }
      return null;
    } catch (e) {
      print('Error getting tourist profile: $e');
      return null;
    }
  }

  // Update tourist location
  Future<void> updateTouristLocation(String touristId, LocationData location) async {
    try {
      await _firestore.collection('tourists').doc(touristId).update({
        'location': location.toMap(),
        'lastUpdated': Timestamp.fromDate(DateTime.now()),
      });
    } catch (e) {
      print('Error updating tourist location: $e');
    }
  }

  // Create alert
  Future<void> createAlert({
    required String userId,
    required String alertType,
    required String description,
    required LocationData location,
  }) async {
    try {
      final now = DateTime.now();
      final alertId = _generateBlockchainHash('$userId$alertType', now);

      final alert = Alert(
        id: alertId,
        userId: userId,
        alertType: alertType,
        description: description,
        location: location,
        timestamp: now,
      );

      await _firestore.collection('alerts').doc(alertId).set(alert.toMap());
    } catch (e) {
      print('Error creating alert: $e');
    }
  }

  // Get all tourists (for police dashboard)
  Stream<List<Tourist>> getAllTourists() {
    return _firestore
        .collection('tourists')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Tourist.fromDocument(doc))
            .toList());
  }

  // Get all alerts (for police dashboard)
  Stream<List<Alert>> getAllAlerts() {
    return _firestore
        .collection('alerts')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Alert.fromDocument(doc))
            .toList());
  }

  // Get alerts for a specific user
  Stream<List<Alert>> getUserAlerts(String userId) {
    return _firestore
        .collection('alerts')
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Alert.fromDocument(doc))
            .toList());
  }

  // Resolve alert
  Future<void> resolveAlert(String alertId, String resolvedBy) async {
    try {
      await _firestore.collection('alerts').doc(alertId).update({
        'isResolved': true,
        'resolvedBy': resolvedBy,
        'resolvedAt': Timestamp.fromDate(DateTime.now()),
      });
    } catch (e) {
      print('Error resolving alert: $e');
    }
  }
}
