import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/state_widgets.dart';
import '../../domain/entities/farm.dart';
import '../cubit/farms_cubit.dart';
import '../cubit/farms_state.dart';
import 'farm_detail_page.dart';

class FarmsMapPage extends StatefulWidget {
  const FarmsMapPage({super.key});

  @override
  State<FarmsMapPage> createState() => _FarmsMapPageState();
}

class _FarmsMapPageState extends State<FarmsMapPage> {
  @override
  void initState() {
    super.initState();
    // Reuses whatever state FarmsCubit already has if the list page
    // loaded it first; otherwise triggers a load.
    final cubit = context.read<FarmsCubit>();
    if (cubit.state is! FarmsLoaded) {
      cubit.loadFarms();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Farms Map')),
      body: BlocBuilder<FarmsCubit, FarmsState>(
        builder: (context, state) {
          if (state is FarmsLoading || state is FarmsInitial) {
            return const LoadingView();
          }
          if (state is FarmsError) {
            return ErrorStateView(
              message: state.message,
              onRetry: () => context.read<FarmsCubit>().loadFarms(),
            );
          }
          if (state is FarmsEmpty) {
            return const EmptyStateView(message: 'No farms to display');
          }

          final farms = (state as FarmsLoaded).farms;
          final center = farms.isNotEmpty
              ? LatLng(farms.first.latitude, farms.first.longitude)
              : const LatLng(19.9975, 73.7898); // Nashik fallback

          return FlutterMap(
            options: MapOptions(initialCenter: center, initialZoom: 13),
            children: [
              TileLayer(
                urlTemplate:
                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.farmsetu_app',
              ),
              MarkerLayer(
                markers: farms.map((farm) => _buildMarker(context, farm)).toList(),
              ),
            ],
          );
        },
      ),
    );
  }

  Marker _buildMarker(BuildContext context, Farm farm) {
    return Marker(
      point: LatLng(farm.latitude, farm.longitude),
      width: 40,
      height: 40,
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => FarmDetailPage(farm: farm)),
          );
        },
        child: Icon(
          Icons.location_on,
          color: farm.verified == true
              ? AppColors.success
              : AppColors.accentOrange,
          size: 36,
        ),
      ),
    );
  }
}
