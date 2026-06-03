class UserModel {
  final String id;
  final String name;
  final String? email;
  final String? profileImageUrl;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final bool isLocationTrackingEnabled;

  UserModel({
    required this.id,
    required this.name,
    this.email,
    this.profileImageUrl,
    required this.createdAt,
    this.updatedAt,
    this.isLocationTrackingEnabled = false,
  });

  @override
  String toString() => 'UserModel(id: $id, name: $name, email: $email)';
}
