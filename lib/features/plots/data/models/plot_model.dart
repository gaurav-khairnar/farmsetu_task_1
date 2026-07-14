import '../../domain/entities/plot.dart';

class PlotModel {
  final int id;
  final String name;
  final String tag;
  final String farmName;
  final String farmerName;
  final double area;
  final String areaUnit;
  final bool? verified;
  final bool active;
  final List<CropInfo> crops;
  final List<List<double>> boundary;

  PlotModel({
    required this.id,
    required this.name,
    required this.tag,
    required this.farmName,
    required this.farmerName,
    required this.area,
    required this.areaUnit,
    required this.verified,
    required this.active,
    required this.crops,
    required this.boundary,
  });

  factory PlotModel.fromJson(Map<String, dynamic> json) {
    final field = json['field'] as Map<String, dynamic>? ?? {};
    final farmRef = field['farm'] as Map<String, dynamic>? ?? {};
    final farmer = json['farmer'] as Map<String, dynamic>? ?? {};
    final areaUnitMap = json['areaUnit'] as Map<String, dynamic>?;

    // area_catered is a GeoJSON Polygon: coordinates is
    // [ [ [lng, lat], [lng, lat], ... ] ] - one ring, list of rings.
    final areaCatered = json['area_catered'] as Map<String, dynamic>?;
    final rawRings = areaCatered?['coordinates'] as List?;
    final firstRing = (rawRings != null && rawRings.isNotEmpty)
        ? (rawRings[0] as List)
        : <dynamic>[];
    final boundary = firstRing.map<List<double>>((point) {
      final p = (point as List).cast<num>();
      // Reorder to [lat, lng] for LatLng consumption downstream.
      return [p[1].toDouble(), p[0].toDouble()];
    }).toList();

    final cropsList = json['crops'] as List? ?? [];
    final crops = cropsList.map<CropInfo>((c) {
      final cropMap = c as Map<String, dynamic>;
      final crop = cropMap['crop'] as Map<String, dynamic>? ?? {};
      final variety = cropMap['variety'] as Map<String, dynamic>? ?? {};
      return CropInfo(
        name: crop['name'] as String? ?? 'Unknown crop',
        colorHex: crop['color'] as String? ?? '#9CA3AF',
        variety: variety['name'] as String? ?? '',
      );
    }).toList();

    return PlotModel(
      id: json['id'] as int? ?? 0,
      name: (json['name'] as String?)?.trim() ?? 'Unnamed Plot',
      tag: json['tag'] as String? ?? '',
      farmName: farmRef['name'] as String? ?? 'Unknown farm',
      farmerName: (farmer['name'] as String?)?.trim() ?? 'Unknown',
      area: (json['area'] as num?)?.toDouble() ?? 0.0,
      areaUnit: areaUnitMap?['name'] as String? ?? '',
      verified: json['verified'] as bool?,
      active: json['active'] as bool? ?? false,
      crops: crops,
      boundary: boundary,
    );
  }

  Plot toEntity() => Plot(
        id: id,
        name: name,
        tag: tag,
        farmName: farmName,
        farmerName: farmerName,
        area: area,
        areaUnit: areaUnit,
        verified: verified,
        active: active,
        crops: crops,
        boundary: boundary,
      );
}
