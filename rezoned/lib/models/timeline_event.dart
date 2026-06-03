class TimelineEvent {
  final String id;
  final String title;
  final String? description;
  final DateTime timestamp;
  final double latitude;
  final double longitude;
  final String? address;
  final EventType type;
  final String? imageUrl;

  TimelineEvent({
    required this.id,
    required this.title,
    this.description,
    required this.timestamp,
    required this.latitude,
    required this.longitude,
    this.address,
    required this.type,
    this.imageUrl,
  });

  @override
  String toString() =>
      'TimelineEvent(id: $id, title: $title, time: $timestamp)';
}

enum EventType { arrival, departure, memory, photo, note }
