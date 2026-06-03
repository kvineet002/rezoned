import 'package:isar/isar.dart';

part 'place_schema.g.dart';

@collection
class PlaceSchema {
  Id? id;

  @Index(unique: true)
  late String placeId;

  late String name;
  late double latitude;
  late double longitude;
  String? address;
  late DateTime firstVisit;
  DateTime? lastVisit;
  late int visitCount;
  String? category;
  String? notes;

  @override
  String toString() =>
      'PlaceSchema(id: $placeId, name: $name, visits: $visitCount)';
}
