import 'package:geocoding/geocoding.dart' as geocoding;
import '../utils/logger.dart';

class GeocodingService {
  static final GeocodingService _instance = GeocodingService._internal();

  factory GeocodingService() {
    return _instance;
  }

  GeocodingService._internal();

  Future<String?> getAddressFromCoordinates(
    double latitude,
    double longitude,
  ) async {
    try {
      Logger.info('Getting address from coordinates: $latitude, $longitude');
      final addresses = await geocoding.placemarkFromCoordinates(
        latitude,
        longitude,
      );

      if (addresses.isNotEmpty) {
        final placemark = addresses.first;
        final address =
            '${placemark.street}, ${placemark.locality}, ${placemark.administrativeArea}';
        Logger.info('Address: $address');
        return address;
      }
      return null;
    } catch (e) {
      Logger.error('Error getting address from coordinates', e);
      return null;
    }
  }

  Future<List<geocoding.Location>?> getCoordinatesFromAddress(
    String address,
  ) async {
    try {
      Logger.info('Getting coordinates from address: $address');
      final locations = await geocoding.locationFromAddress(address);
      Logger.info('Found ${locations.length} location(s)');
      return locations;
    } catch (e) {
      Logger.error('Error getting coordinates from address', e);
      return null;
    }
  }
}
