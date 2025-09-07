import 'package:cloud_firestore/cloud_firestore.dart';
import 'location_data.dart';

/// Tourist model representing a registered tourist in the system
class Tourist {
  final String id; // Mock blockchain hash
  final String userId; // Firebase Auth UID
  final String email;
  final String fullName;
  final String phoneNumber;
  final String idNumber; // Aadhaar/Passport number
  final String idType; // 'aadhaar' or 'passport'
  final String tripItinerary;
  final List<String> emergencyContacts;
  final LocationData location;
  final DateTime createdAt;
  final DateTime lastUpdated;

  Tourist({
    required this.id,
    required this.userId,
    required this.email,
    required this.fullName,
    required this.phoneNumber,
    required this.idNumber,
    required this.idType,
    required this.tripItinerary,
    required this.emergencyContacts,
    required this.location,
    required this.createdAt,
    required this.lastUpdated,
  });

  /// Convert Tourist to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'email': email,
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'idNumber': idNumber,
      'idType': idType,
      'tripItinerary': tripItinerary,
      'emergencyContacts': emergencyContacts,
      'location': location.toMap(),
      'createdAt': Timestamp.fromDate(createdAt),
      'lastUpdated': Timestamp.fromDate(lastUpdated),
    };
  }

  /// Create Tourist from Firestore document
  factory Tourist.fromMap(Map<String, dynamic> map) {
    return Tourist(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      email: map['email'] ?? '',
      fullName: map['fullName'] ?? '',
      phoneNumber: map['phoneNumber'] ?? '',
      idNumber: map['idNumber'] ?? '',
      idType: map['idType'] ?? '',
      tripItinerary: map['tripItinerary'] ?? '',
      emergencyContacts: List<String>.from(map['emergencyContacts'] ?? []),
      location: LocationData.fromMap(map['location'] ?? {}),
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      lastUpdated: (map['lastUpdated'] as Timestamp).toDate(),
    );
  }

  /// Create Tourist from Firestore document snapshot
  factory Tourist.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Tourist.fromMap(data);
  }
}

