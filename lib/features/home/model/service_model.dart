/// Model for services near me.
class ServiceModel {
  const ServiceModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    this.providerName,
    this.rating,
  });

  final String id;
  final String name;
  final String imageUrl;
  final double price;
  final String? providerName;
  final double? rating;
}
