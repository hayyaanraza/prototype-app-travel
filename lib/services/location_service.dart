import 'dart:async';
import 'package:location/location.dart' as loc;
import 'package:permission_handler/permission_handler.dart';
import '../models/location_data.dart' as models;
import '../models/high_risk_zone.dart';
import 'firebase_service.dart';

/// Service for handling location tracking and geo-fencing
class LocationService {
  final loc.Location _location = loc.Location();
  final FirebaseService _firebaseService = FirebaseService();
  final List<HighRiskZone> _highRiskZones = HighRiskZones.predefinedZones;
  
  StreamSubscription<loc.LocationData>? _locationSubscription;
  models.LocationData? _lastLocation;
  DateTime? _lastLocationUpdate;
  Timer? _inactivityTimer;
  
  bool _isTracking = false;
  String? _currentTouristId;

  /// Start location tracking for a tourist
  Future<bool> startTracking(String touristId) async {
    try {
      // Request location permissions
      final permission = await _requestLocationPermission();
      if (!permission) {
        print('Location permission denied');
        return false;
      }

      // Check if location services are enabled
      final serviceEnabled = await _location.serviceEnabled();
      if (!serviceEnabled) {
        final serviceRequested = await _location.requestService();
        if (!serviceRequested) {
          print('Location service not enabled');
          return false;
        }
      }

      _currentTouristId = touristId;
      _isTracking = true;

      // Start location updates every 1-2 seconds
      _locationSubscription = _location.onLocationChanged.listen(
        (loc.LocationData locationData) {
          _onLocationUpdate(locationData);
        },
        onError: (error) {
          print('Location tracking error: $error');
        },
      );

      print('Location tracking started for tourist: $touristId');
      return true;
    } catch (e) {
      print('Error starting location tracking: $e');
      return false;
    }
  }

  /// Stop location tracking
  void stopTracking() {
    _locationSubscription?.cancel();
    _inactivityTimer?.cancel();
    _isTracking = false;
    _currentTouristId = null;
    _lastLocation = null;
    _lastLocationUpdate = null;
    print('Location tracking stopped');
  }

  /// Handle location updates
  void _onLocationUpdate(loc.LocationData locationData) async {
    if (!_isTracking || _currentTouristId == null) return;

    final currentLocation = models.LocationData(
      latitude: locationData.latitude ?? 0.0,
      longitude: locationData.longitude ?? 0.0,
      accuracy: locationData.accuracy,
      timestamp: DateTime.now(),
    );

    // Update last known location
    _lastLocation = currentLocation;
    _lastLocationUpdate = DateTime.now();

    // Update tourist location in Firestore
    await _firebaseService.updateTouristLocation(_currentTouristId!, currentLocation);

    // Check for geo-fencing alerts
    await _checkGeoFencing(currentLocation);

    // Reset inactivity timer
    _resetInactivityTimer();
  }

  /// Check if current location is in any high-risk zone
  Future<void> _checkGeoFencing(models.LocationData location) async {
    final zones = HighRiskZones.getZonesForLocation(location);
    
    for (final zone in zones) {
      await _firebaseService.createAlert(
        userId: _currentTouristId!,
        alertType: 'geo-fence',
        description: 'Entered high-risk zone: ${zone.name} - ${zone.description}',
        location: location,
      );
      
      print('GEO-FENCE ALERT: Tourist entered ${zone.name}');
    }
  }

  /// Reset inactivity timer
  void _resetInactivityTimer() {
    _inactivityTimer?.cancel();
    _inactivityTimer = Timer(const Duration(minutes: 5), () {
      _checkInactivity();
    });
  }

  /// Check for prolonged inactivity
  void _checkInactivity() async {
    if (_lastLocationUpdate == null) return;

    final timeSinceLastUpdate = DateTime.now().difference(_lastLocationUpdate!);
    if (timeSinceLastUpdate.inMinutes >= 5) {
      await _firebaseService.createAlert(
        userId: _currentTouristId!,
        alertType: 'prolonged-inactivity',
        description: 'No location updates for ${timeSinceLastUpdate.inMinutes} minutes',
        location: _lastLocation ?? models.LocationData(
          latitude: 0.0,
          longitude: 0.0,
          timestamp: DateTime.now(),
        ),
      );
      
      print('INACTIVITY ALERT: Tourist inactive for ${timeSinceLastUpdate.inMinutes} minutes');
    }
  }

  /// Request location permission
  Future<bool> _requestLocationPermission() async {
    final status = await Permission.location.request();
    return status == PermissionStatus.granted;
  }

  /// Get current location
  Future<models.LocationData?> getCurrentLocation() async {
    try {
      final permission = await _requestLocationPermission();
      if (!permission) return null;

      final locationData = await _location.getLocation();
      return models.LocationData(
        latitude: locationData.latitude ?? 0.0,
        longitude: locationData.longitude ?? 0.0,
        accuracy: locationData.accuracy,
        timestamp: DateTime.now(),
      );
    } catch (e) {
      print('Error getting current location: $e');
      return null;
    }
  }

  /// Get high-risk zones
  List<HighRiskZone> get highRiskZones => _highRiskZones;

  /// Check if tracking is active
  bool get isTracking => _isTracking;

  /// Get last known location
  models.LocationData? get lastLocation => _lastLocation;
}
