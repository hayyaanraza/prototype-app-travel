import 'location_data.dart' as models;

/// High-risk zone model for geo-fencing
class HighRiskZone {
  final String id;
  final String name;
  final String description;
  final models.LocationData center;
  final double radiusMeters; // Radius in meters
  final String riskLevel; // 'low', 'medium', 'high', 'critical'
  final List<String> warnings; // Warning messages for this zone

  HighRiskZone({
    required this.id,
    required this.name,
    required this.description,
    required this.center,
    required this.radiusMeters,
    required this.riskLevel,
    required this.warnings,
  });

  /// Check if a location is within this high-risk zone
  bool containsLocation(models.LocationData location) {
    final distance = center.distanceTo(location);
    return distance <= radiusMeters;
  }

  /// Get risk level color
  String get riskLevelColor {
    switch (riskLevel) {
      case 'critical':
        return 'red';
      case 'high':
        return 'orange';
      case 'medium':
        return 'yellow';
      case 'low':
        return 'green';
      default:
        return 'gray';
    }
  }

  /// Get risk level display name
  String get riskLevelDisplayName {
    switch (riskLevel) {
      case 'critical':
        return 'Critical Risk';
      case 'high':
        return 'High Risk';
      case 'medium':
        return 'Medium Risk';
      case 'low':
        return 'Low Risk';
      default:
        return 'Unknown Risk';
    }
  }
}

/// Predefined high-risk zones for the hackathon demo
class HighRiskZones {
  static List<HighRiskZone> get predefinedZones => [
    // Example high-risk zones (replace with actual coordinates for your demo)
    HighRiskZone(
      id: 'zone_1',
      name: 'Downtown Nightlife District',
      description: 'High crime area during late hours',
      center: models.LocationData(
        latitude: 28.6139, // Delhi coordinates (example)
        longitude: 77.2090,
        timestamp: DateTime.now(),
      ),
      radiusMeters: 500,
      riskLevel: 'high',
      warnings: [
        'Avoid walking alone at night',
        'Stay in well-lit areas',
        'Keep emergency contacts handy'
      ],
    ),
    HighRiskZone(
      id: 'zone_2',
      name: 'Remote Tourist Area',
      description: 'Isolated area with limited police presence',
      center: models.LocationData(
        latitude: 28.7041,
        longitude: 77.1025,
        timestamp: DateTime.now(),
      ),
      radiusMeters: 300,
      riskLevel: 'critical',
      warnings: [
        'High risk of theft and harassment',
        'Travel in groups only',
        'Inform authorities before visiting'
      ],
    ),
    HighRiskZone(
      id: 'zone_3',
      name: 'Construction Zone',
      description: 'Active construction site with safety hazards',
      center: models.LocationData(
        latitude: 28.5355,
        longitude: 77.3910,
        timestamp: DateTime.now(),
      ),
      radiusMeters: 200,
      riskLevel: 'medium',
      warnings: [
        'Wear safety equipment',
        'Follow safety protocols',
        'Report any incidents immediately'
      ],
    ),
    HighRiskZone(
      id: 'zone_4',
      name: 'Waterfront Area',
      description: 'Unsafe waterfront with strong currents',
      center: models.LocationData(
        latitude: 28.5921,
        longitude: 77.2431,
        timestamp: DateTime.now(),
      ),
      radiusMeters: 150,
      riskLevel: 'high',
      warnings: [
        'No swimming allowed',
        'Stay away from water edge',
        'Life jackets required'
      ],
    ),
  ];

  /// Check if a location is in any high-risk zone
  static HighRiskZone? getZoneForLocation(models.LocationData location) {
    for (final zone in predefinedZones) {
      if (zone.containsLocation(location)) {
        return zone;
      }
    }
    return null;
  }

  /// Get all zones that contain a location
  static List<HighRiskZone> getZonesForLocation(models.LocationData location) {
    return predefinedZones.where((zone) => zone.containsLocation(location)).toList();
  }
}
