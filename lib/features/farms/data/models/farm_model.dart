import '../../domain/entities/farm.dart';

// maps farm_locations.json -> Farm entity
class FarmModel {
  final int id;
  final String name;
  final String tag;
  final String farmerName;
  final bool? verified;
  final bool active;
  final bool? farmSetuQC;
  final String village;
  final String? taluka;
  final String district;
  final String state;
  final String pincode;
  final double latitude;
  final double longitude;

  FarmModel({
    required this.id,
    required this.name,
    required this.tag,
    required this.farmerName,
    required this.verified,
    required this.active,
    required this.farmSetuQC,
    required this.village,
    required this.taluka,
    required this.district,
    required this.state,
    required this.pincode,
    required this.latitude,
    required this.longitude,
  });

  factory FarmModel.fromJson(Map<String, dynamic> json) {
    final address = json['address'] as Map<String, dynamic>? ?? {};
    final location = address['location'] as Map<String, dynamic>?;
    // NOTE: coords come in as [lng, lat], not [lat, lng]. got bitten by
    // this once already, don't flip it back.
    final coords = (location?['coordinates'] as List?)?.cast<num>();
    final farmer = json['farmer'] as Map<String, dynamic>? ?? {};

    return FarmModel(
      id: json['id'] as int? ?? 0,
      name: (json['name'] as String?)?.trim() ?? 'Unnamed Farm',
      tag: json['tag'] as String? ?? '',
      farmerName: (farmer['name'] as String?)?.trim() ?? 'Unknown',
      verified: json['verified'] as bool?,
      active: json['active'] as bool? ?? false,
      farmSetuQC: json['farmSetuQC'] as bool?,
      village: address['village'] as String? ?? 'Unknown village',
      taluka: address['taluka'] as String?,
      district: address['district'] as String? ?? 'Unknown district',
      state: address['state'] as String? ?? 'Unknown state',
      pincode: address['pincode'] as String? ?? '',
      longitude: coords != null && coords.isNotEmpty
          ? coords[0].toDouble()
          : 0.0,
      latitude: coords != null && coords.length > 1
          ? coords[1].toDouble()
          : 0.0,
    );
  }

  Farm toEntity() => Farm(
        id: id,
        name: name,
        tag: tag,
        farmerName: farmerName,
        verified: verified,
        active: active,
        farmSetuQC: farmSetuQC,
        village: village,
        taluka: taluka,
        district: district,
        state: state,
        pincode: pincode,
        latitude: latitude,
        longitude: longitude,
      );
}
