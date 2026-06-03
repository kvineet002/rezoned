import 'package:isar/isar.dart';

part 'timeline_schema.g.dart';

@collection
class TimelineSchema {
  Id? id;

  @Index(unique: true)
  late String eventId;

  late String title;
  String? description;
  late DateTime timestamp;
  late double latitude;
  late double longitude;
  String? address;
  late String type;
  String? imageUrl;

  @override
  String toString() =>
      'TimelineSchema(id: $eventId, title: $title, time: $timestamp)';
}
