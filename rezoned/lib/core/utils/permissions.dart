import 'package:permission_handler/permission_handler.dart';
import 'logger.dart';

class PermissionsHelper {
  static Future<bool> requestLocationPermission() async {
    try {
      final status = await Permission.location.request();
      Logger.info('Location permission status: $status');
      return status.isGranted;
    } catch (e) {
      Logger.error('Error requesting location permission', e);
      return false;
    }
  }

  static Future<bool> requestNotificationPermission() async {
    try {
      final status = await Permission.notification.request();
      Logger.info('Notification permission status: $status');
      return status.isGranted;
    } catch (e) {
      Logger.error('Error requesting notification permission', e);
      return false;
    }
  }

  static Future<bool> isLocationPermissionGranted() async {
    final status = await Permission.location.status;
    return status.isGranted;
  }

  static Future<bool> isNotificationPermissionGranted() async {
    final status = await Permission.notification.status;
    return status.isGranted;
  }
}
