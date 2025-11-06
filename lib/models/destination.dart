class Destination {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final double rating;
  final List<String>? attractions;
  final double latitude;
  final double longitude;
  final String? detailedDescription;
  final String? bestTimeToVisit;

  Destination({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.rating,
    this.attractions,
    required this.latitude,
    required this.longitude,
    this.detailedDescription,
    this.bestTimeToVisit,
  });
}

