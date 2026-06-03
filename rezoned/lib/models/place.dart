class Place {
  final String id;
  final String name;
  final double latitude;
  final double longitude;
  final String? address;
  final DateTime firstVisit;
  final DateTime? lastVisit;
  final int visitCount;
  final String? category;
  final String? notes;

  Place({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    this.address,
    required this.firstVisit,
    this.lastVisit,
    this.visitCount = 1,
    this.category,
    this.notes,
  });

  @override
  String toString() => 'Place(id: $id, name: $name, visits: $visitCount)';
}
