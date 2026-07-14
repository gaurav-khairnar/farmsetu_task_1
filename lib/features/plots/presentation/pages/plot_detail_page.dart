import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../weather/data/datasources/weather_remote_datasource.dart';
import '../../../weather/data/repositories/weather_repository_impl.dart';
import '../../../weather/presentation/cubit/weather_cubit.dart';
import '../../../weather/presentation/widgets/weather_card.dart';
import '../../../../core/network/dio_client.dart';
import '../../domain/entities/plot.dart';

Color _colorFromHex(String hex) {
  var value = hex.replaceAll('#', '');
  if (value.length == 6) value = 'FF$value';
  return Color(int.parse(value, radix: 16));
}

class PlotDetailPage extends StatelessWidget {
  final Plot plot;
  const PlotDetailPage({super.key, required this.plot});

  @override
  Widget build(BuildContext context) {
    final centroid = plot.centroid;
    return Scaffold(
      appBar: AppBar(title: Text(plot.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          BlocProvider(
            create: (_) => WeatherCubit(
              WeatherRepositoryImpl(
                WeatherRemoteDataSourceImpl(DioClient()),
                DioClient(),
              ),
            ),
            child: WeatherCard(
              latitude: centroid[0],
              longitude: centroid[1],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Plot Details',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  _row('Farmer', plot.farmerName),
                  _row('Farm', plot.farmName),
                  _row('Area', '${plot.area.toStringAsFixed(2)} ${plot.areaUnit}'),
                  _row(
                    'Verified',
                    plot.verified == null
                        ? 'Unknown'
                        : (plot.verified! ? 'Yes' : 'No'),
                  ),
                  _row('Active', plot.active ? 'Yes' : 'No'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (plot.crops.isNotEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Crops',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    ...plot.crops.map(
                      (crop) => ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: CircleAvatar(
                          backgroundColor: _colorFromHex(crop.colorHex),
                        ),
                        title: Text(crop.name),
                        subtitle: Text(
                          crop.variety.isNotEmpty ? crop.variety : 'No variety specified',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
