import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../weather/data/datasources/weather_remote_datasource.dart';
import '../../../weather/data/repositories/weather_repository_impl.dart';
import '../../../weather/presentation/cubit/weather_cubit.dart';
import '../../../weather/presentation/widgets/weather_card.dart';
import '../../../../core/network/dio_client.dart';
import '../../domain/entities/farm.dart';

class FarmDetailPage extends StatelessWidget {
  final Farm farm;
  const FarmDetailPage({super.key, required this.farm});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(farm.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Weather Cubit is scoped to this page - each detail screen
          // gets its own instance rather than sharing one app-wide.
          BlocProvider(
            create: (_) => WeatherCubit(
              WeatherRepositoryImpl(
                WeatherRemoteDataSourceImpl(DioClient()),
                DioClient(),
              ),
            ),
            child: WeatherCard(
              latitude: farm.latitude,
              longitude: farm.longitude,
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
                    'Farm Details',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  _detailRow('Farmer', farm.farmerName),
                  _detailRow('Village', farm.village),
                  _detailRow('Taluka', farm.taluka ?? 'Not specified'),
                  _detailRow('District', farm.district),
                  _detailRow('State', farm.state),
                  _detailRow('Pincode', farm.pincode),
                  _detailRow(
                    'Verified',
                    farm.verified == null
                        ? 'Unknown'
                        : (farm.verified! ? 'Yes' : 'No'),
                  ),
                  _detailRow('Active', farm.active ? 'Yes' : 'No'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
