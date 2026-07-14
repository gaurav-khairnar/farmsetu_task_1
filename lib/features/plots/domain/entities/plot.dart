import 'package:equatable/equatable.dart';

class CropInfo extends Equatable {
  final String name;
  final String colorHex;
  final String variety;

  const CropInfo({
    required this.name,
    required this.colorHex,
    required this.variety,
  });

  @override
  List<Object?> get props => [name, colorHex, variety];
}

class Plot extends Equatable {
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
  // Polygon boundary as (lat, lng) pairs, already reordered from GeoJSON.
  final List<List<double>> boundary;

  const Plot({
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

  /// Rough centroid of the polygon, used to center the detail-page
  /// weather lookup and to place a label/marker on the map.
  List<double> get centroid {
    if (boundary.isEmpty) return [0.0, 0.0];
    double latSum = 0, lngSum = 0;
    for (final point in boundary) {
      latSum += point[0];
      lngSum += point[1];
    }
    return [latSum / boundary.length, lngSum / boundary.length];
  }

  @override
  List<Object?> get props => [id, name, boundary];
}
