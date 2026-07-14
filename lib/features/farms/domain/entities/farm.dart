import 'package:equatable/equatable.dart';

class Farm extends Equatable {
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

  const Farm({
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

  @override
  List<Object?> get props => [id, name, latitude, longitude];
}
