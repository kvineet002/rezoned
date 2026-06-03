import 'package:flutter/material.dart';
import '../../core/utils/permissions.dart';

class PermissionsScreen extends StatefulWidget {
  const PermissionsScreen({super.key});

  @override
  State<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends State<PermissionsScreen> {
  bool _locationGranted = false;
  bool _notificationGranted = false;

  @override
  void initState() {
    super.initState();
    _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    final location = await PermissionsHelper.isLocationPermissionGranted();
    final notification =
        await PermissionsHelper.isNotificationPermissionGranted();

    setState(() {
      _locationGranted = location;
      _notificationGranted = notification;
    });
  }

  Future<void> _requestLocationPermission() async {
    final granted = await PermissionsHelper.requestLocationPermission();
    setState(() => _locationGranted = granted);
  }

  Future<void> _requestNotificationPermission() async {
    final granted = await PermissionsHelper.requestNotificationPermission();
    setState(() => _notificationGranted = granted);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Permissions')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildPermissionCard(
            title: 'Location Permission',
            description:
                'We need access to your location to track your journey',
            granted: _locationGranted,
            onRequest: _requestLocationPermission,
          ),
          const SizedBox(height: 16),
          _buildPermissionCard(
            title: 'Notification Permission',
            description:
                'We need to send you notifications about important events',
            granted: _notificationGranted,
            onRequest: _requestNotificationPermission,
          ),
        ],
      ),
    );
  }

  Widget _buildPermissionCard({
    required String title,
    required String description,
    required bool granted,
    required VoidCallback onRequest,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(description),
                    ],
                  ),
                ),
                Icon(
                  granted ? Icons.check_circle : Icons.close,
                  color: granted ? Colors.green : Colors.red,
                ),
              ],
            ),
            if (!granted) ...[
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onRequest,
                  child: const Text('Grant Permission'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
