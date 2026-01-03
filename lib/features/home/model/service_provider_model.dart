/// Model for service providers.
class ServiceProviderModel {
  const ServiceProviderModel({
    required this.id,
    required this.name,
    required this.profession,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    required this.hourlyRate,
    this.distance,
  });

  final String id;
  final String name;
  final String profession;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  final double hourlyRate;
  final String? distance;
}
