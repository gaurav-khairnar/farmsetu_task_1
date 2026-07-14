import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/plot_model.dart';

abstract class PlotLocalDataSource {
  Future<List<PlotModel>> getPlots();
}

class PlotLocalDataSourceImpl implements PlotLocalDataSource {
  static const _assetPath = 'assets/data/plots.json';

  @override
  Future<List<PlotModel>> getPlots() async {
    final raw = await rootBundle.loadString(_assetPath);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = decoded['data']['plot'] as List;
    return list
        .map((item) => PlotModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
