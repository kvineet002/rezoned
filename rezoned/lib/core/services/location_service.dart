import 'package:geolocator/geolocator.dart';
import '../utils/logger.dart';

class LocationService {
  static final LocationService _instance = LocationService._internal();

  factory LocationService() {
    return _instance;
  }

  LocationService._internal();

  Future<Position?> getCurrentLocation() async {
    try {
      Logger.info('Getting current location...');
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      Logger.info('Location: ${position.latitude}, ${position.longitude}');
      return position;
    } catch (e) {
      Logger.error('Error getting current location', e);
      return null;
    }
  }

  Future<Stream<Position>> getLocationStream() async {
    try {
      Logger.info('Starting location stream...');
      return Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 10, // minimum distance in meters
        ),
      );
    } catch (e) {
      Logger.error('Error getting location stream', e);
      rethrow;
    }
  }

  Future<bool> isLocationServiceEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }
}
