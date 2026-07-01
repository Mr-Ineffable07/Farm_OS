class UserModel {
  final String id;
  final String phoneNumber;
  final String? name;
  final String? village;
  final String? taluka;
  final String? district;
  final double? latitude;
  final double? longitude;
  final bool isEquipmentOwner;
  final bool isFarmer;
  final DateTime createdAt;

  const UserModel({
    required this.id,
    required this.phoneNumber,
    this.name,
    this.village,
    this.taluka,
    this.district,
    this.latitude,
    this.longitude,
    this.isEquipmentOwner = false,
    this.isFarmer = true,
    required this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'].toString(),
      phoneNumber: json['phone_number'].toString(),
      name: json['name'] as String?,
      village: json['village'] as String?,
      taluka: json['taluka'] as String?,
      district: json['district'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      isEquipmentOwner: json['is_equipment_owner'] as bool? ?? false,
      isFarmer: json['is_farmer'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'phoneNumber': phoneNumber,
      'name': name,
      'village': village,
      'taluka': taluka,
      'district': district,
      'latitude': latitude,
      'longitude': longitude,
      'isEquipmentOwner': isEquipmentOwner,
      'isFarmer': isFarmer,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  UserModel copyWith({
    String? name,
    String? village,
    String? taluka,
    String? district,
    double? latitude,
    double? longitude,
    bool? isEquipmentOwner,
    bool? isFarmer,
  }) {
    return UserModel(
      id: id,
      phoneNumber: phoneNumber,
      name: name ?? this.name,
      village: village ?? this.village,
      taluka: taluka ?? this.taluka,
      district: district ?? this.district,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isEquipmentOwner: isEquipmentOwner ?? this.isEquipmentOwner,
      isFarmer: isFarmer ?? this.isFarmer,
      createdAt: createdAt,
    );
  }
}
