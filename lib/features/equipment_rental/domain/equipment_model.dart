class EquipmentModel {
  final String id;
  final String ownerId;
  final String category;
  final String title;
  final String? description;
  final int? horsepower;
  final double price;
  final String pricingUnit;
  final String? village;
  final String? taluka;
  final String? district;
  final double? latitude;
  final double? longitude;
  final bool isAvailable;
  final DateTime createdAt;

  const EquipmentModel({
    required this.id,
    required this.ownerId,
    required this.category,
    required this.title,
    this.description,
    this.horsepower,
    required this.price,
    required this.pricingUnit,
    this.village,
    this.taluka,
    this.district,
    this.latitude,
    this.longitude,
    required this.isAvailable,
    required this.createdAt,
  });

  factory EquipmentModel.fromJson(Map<String, dynamic> json) {
    return EquipmentModel(
      id: json['id'].toString(),
      ownerId: json['owner_id'].toString(),
      category: json['category'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      horsepower: json['horsepower'] as int?,
      price: (json['price'] as num).toDouble(),
      pricingUnit: json['pricing_unit'] as String,
      village: json['village'] as String?,
      taluka: json['taluka'] as String?,
      district: json['district'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      isAvailable: json['is_available'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}
