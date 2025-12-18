class Destination {
  final String id;
  final String placeName;
  final String location;
  final String description;
  final double rating;
  final DateTime createdAt;
  final String userId;

  Destination({
    required this.id,
    required this.placeName,
    required this.location,
    required this.description,
    required this.rating,
    required this.createdAt,
    required this.userId,
  });

  Map<String, dynamic> toMap() {
    return {
      'placeName': placeName,
      'location': location,
      'description': description,
      'rating': rating,
      'createdAt': createdAt.toIso8601String(),
      'userId': userId,
    };
  }

  factory Destination.fromMap(String id, Map<String, dynamic> map) {
    return Destination(
      id: id,
      placeName: map['placeName'],
      location: map['location'],
      description: map['description'],
      rating: (map['rating'] as num).toDouble(),
      createdAt: DateTime.parse(map['createdAt']),
      userId: map['userId'],
    );
  }
}
