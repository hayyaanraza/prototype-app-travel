import 'package:flutter/material.dart';
import '../services/firebase_service.dart';
import '../models/tourist.dart';
import '../models/alert.dart';

/// Police dashboard for monitoring tourists and alerts
class PoliceDashboardScreen extends StatefulWidget {
  const PoliceDashboardScreen({super.key});

  @override
  State<PoliceDashboardScreen> createState() => _PoliceDashboardScreenState();
}

class _PoliceDashboardScreenState extends State<PoliceDashboardScreen>
    with SingleTickerProviderStateMixin {
  final _firebaseService = FirebaseService();
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Police Dashboard'),
        backgroundColor: Colors.blue[900],
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.people), text: 'Tourists'),
            Tab(icon: Icon(Icons.warning), text: 'Alerts'),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back),
            tooltip: 'Back to Tourist App',
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildTouristsTab(),
          _buildAlertsTab(),
        ],
      ),
    );
  }

  Widget _buildTouristsTab() {
    return StreamBuilder<List<Tourist>>(
      stream: _firebaseService.getAllTourists(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(
            child: Text('Error: ${snapshot.error}'),
          );
        }

        final tourists = snapshot.data ?? [];

        if (tourists.isEmpty) {
          return const Center(
            child: Text('No tourists registered'),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: tourists.length,
          itemBuilder: (context, index) {
            final tourist = tourists[index];
            return _buildTouristCard(tourist);
          },
        );
      },
    );
  }

  Widget _buildAlertsTab() {
    return StreamBuilder<List<Alert>>(
      stream: _firebaseService.getAllAlerts(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(
            child: Text('Error: ${snapshot.error}'),
          );
        }

        final alerts = snapshot.data ?? [];

        if (alerts.isEmpty) {
          return const Center(
            child: Text('No alerts'),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: alerts.length,
          itemBuilder: (context, index) {
            final alert = alerts[index];
            return _buildAlertCard(alert);
          },
        );
      },
    );
  }

  Widget _buildTouristCard(Tourist tourist) {
    final timeAgo = _getTimeAgo(tourist.lastUpdated);
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.blue[100],
                  child: Text(
                    tourist.fullName[0].toUpperCase(),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tourist.fullName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        tourist.email,
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Active',
                    style: TextStyle(
                      color: Colors.green[800],
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildInfoRow('Phone', tourist.phoneNumber),
            _buildInfoRow('ID Type', tourist.idType.toUpperCase()),
            _buildInfoRow('ID Number', tourist.idNumber),
            _buildInfoRow('Location', tourist.location.coordinatesString),
            _buildInfoRow('Last Updated', timeAgo),
            const SizedBox(height: 8),
            const Text(
              'Trip Itinerary:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              tourist.tripItinerary,
              style: TextStyle(color: Colors.grey[700]),
            ),
            const SizedBox(height: 8),
            const Text(
              'Emergency Contacts:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            ...tourist.emergencyContacts.map((contact) => Text(
              '• $contact',
              style: TextStyle(color: Colors.grey[700]),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildAlertCard(Alert alert) {
    final timeAgo = _getTimeAgo(alert.timestamp);
    final color = _getAlertColor(alert.alertType);
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(
              color: color,
              width: 4,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    _getAlertIcon(alert.alertType),
                    color: color,
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      alert.alertTypeDisplayName,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: alert.isResolved ? Colors.green[100] : Colors.red[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      alert.isResolved ? 'Resolved' : 'Active',
                      style: TextStyle(
                        color: alert.isResolved ? Colors.green[800] : Colors.red[800],
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                alert.description,
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 8),
              _buildInfoRow('User ID', alert.userId),
              _buildInfoRow('Location', alert.location.coordinatesString),
              _buildInfoRow('Time', timeAgo),
              if (alert.isResolved) ...[
                _buildInfoRow('Resolved By', alert.resolvedBy ?? 'Unknown'),
                _buildInfoRow('Resolved At', _getTimeAgo(alert.resolvedAt!)),
              ],
              if (!alert.isResolved) ...[
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => _resolveAlert(alert),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Mark as Resolved'),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  Color _getAlertColor(String alertType) {
    switch (alertType) {
      case 'panic':
        return Colors.red;
      case 'geo-fence':
        return Colors.orange;
      case 'prolonged-inactivity':
        return Colors.yellow[700]!;
      default:
        return Colors.grey;
    }
  }

  IconData _getAlertIcon(String alertType) {
    switch (alertType) {
      case 'panic':
        return Icons.warning;
      case 'geo-fence':
        return Icons.location_on;
      case 'prolonged-inactivity':
        return Icons.timer_off;
      default:
        return Icons.info;
    }
  }

  String _getTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays} day(s) ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour(s) ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute(s) ago';
    } else {
      return 'Just now';
    }
  }

  Future<void> _resolveAlert(Alert alert) async {
    try {
      await _firebaseService.resolveAlert(alert.id, 'Police Officer');
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Alert resolved successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to resolve alert: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
