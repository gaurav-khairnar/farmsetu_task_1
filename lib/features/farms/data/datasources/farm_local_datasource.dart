import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/farm_model.dart';

// reads from the bundled asset for now - swap for a remote datasource
// later without touching the repository/cubit
abstract class FarmLocalDataSource {
  Future<List<FarmModel>> getFarms();
}

class FarmLocalDataSourceImpl implements FarmLocalDataSource {
  static const _assetPath = 'assets/data/farm_locations.json';

  @override
  Future<List<FarmModel>> getFarms() async {
    final raw = await rootBundle.loadString(_assetPath);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = decoded['data']['farm'] as List;
    return list
        .map((item) => FarmModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
