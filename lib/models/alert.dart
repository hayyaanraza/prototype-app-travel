import 'package:cloud_firestore/cloud_firestore.dart';
import 'location_data.dart';

/// Alert model representing various types of safety alerts
class Alert {
  final String id;
  final String userId;
  final String alertType; // 'geo-fence', 'prolonged-inactivity', 'panic'
  final String description;
  final LocationData location;
  final DateTime timestamp;
  final bool isResolved;
  final String? resolvedBy;
  final DateTime? resolvedAt;

  Alert({
    required this.id,
    required this.userId,
    required this.alertType,
    required this.description,
    required this.location,
    required this.timestamp,
    this.isResolved = false,
    this.resolvedBy,
    this.resolvedAt,
  });

  /// Convert Alert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'alertType': alertType,
      'description': description,
      'location': location.toMap(),
      'timestamp': Timestamp.fromDate(timestamp),
      'isResolved': isResolved,
      'resolvedBy': resolvedBy,
      'resolvedAt': resolvedAt != null ? Timestamp.fromDate(resolvedAt!) : null,
    };
  }

  /// Create Alert from Firestore document
  factory Alert.fromMap(Map<String, dynamic> map) {
    return Alert(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      alertType: map['alertType'] ?? '',
      description: map['description'] ?? '',
      location: LocationData.fromMap(map['location'] ?? {}),
      timestamp: (map['timestamp'] as Timestamp).toDate(),
      isResolved: map['isResolved'] ?? false,
      resolvedBy: map['resolvedBy'],
      resolvedAt: map['resolvedAt'] != null 
          ? (map['resolvedAt'] as Timestamp).toDate() 
          : null,
    );
  }

  /// Create Alert from Firestore document snapshot
  factory Alert.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Alert.fromMap(data);
  }

  /// Get alert type display name
  String get alertTypeDisplayName {
    switch (alertType) {
      case 'geo-fence':
        return 'High-Risk Zone Alert';
      case 'prolonged-inactivity':
        return 'Inactivity Alert';
      case 'panic':
        return 'Panic Button Alert';
      default:
        return 'Unknown Alert';
    }
  }

  /// Get alert priority color
  String get priorityColor {
    switch (alertType) {
      case 'panic':
        return 'red';
      case 'geo-fence':
        return 'orange';
      case 'prolonged-inactivity':
        return 'yellow';
      default:
        return 'gray';
    }
  }
}

