class LocationPoint {
  final double latitude;
  final double longitude;
  final double? altitude;
  final double? accuracy;
  final DateTime timestamp;
  final String? address;

  LocationPoint({
    required this.latitude,
    required this.longitude,
    this.altitude,
    this.accuracy,
    required this.timestamp,
    this.address,
  });

  @override
  String toString() =>
      'LocationPoint(lat: $latitude, lng: $longitude, time: $timestamp)';
}
