import 'package:isar/isar.dart';

part 'location_schema.g.dart';

@collection
class LocationSchema {
  Id? id;

  late double latitude;
  late double longitude;
  double? altitude;
  double? accuracy;
  late DateTime timestamp;
  String? address;

  @override
  String toString() =>
      'LocationSchema(lat: $latitude, lng: $longitude, time: $timestamp)';
}
