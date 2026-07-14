import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../../../core/utils/state_widgets.dart';
import '../../domain/entities/plot.dart';
import '../cubit/plots_cubit.dart';
import '../cubit/plots_state.dart';
import 'plot_detail_page.dart';

Color _colorFromHex(String hex) {
  var value = hex.replaceAll('#', '');
  if (value.length == 6) value = 'FF$value';
  return Color(int.parse(value, radix: 16));
}

class PlotsMapPage extends StatefulWidget {
  const PlotsMapPage({super.key});

  @override
  State<PlotsMapPage> createState() => _PlotsMapPageState();
}

class _PlotsMapPageState extends State<PlotsMapPage> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<PlotsCubit>();
    if (cubit.state is! PlotsLoaded) {
      cubit.loadPlots();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Plots Map')),
      body: BlocBuilder<PlotsCubit, PlotsState>(
        builder: (context, state) {
          if (state is PlotsLoading || state is PlotsInitial) {
            return const LoadingView();
          }
          if (state is PlotsError) {
            return ErrorStateView(
              message: state.message,
              onRetry: () => context.read<PlotsCubit>().loadPlots(),
            );
          }
          if (state is PlotsEmpty) {
            return const EmptyStateView(message: 'No plots to display');
          }

          final plots = (state as PlotsLoaded).plots;
          final validPlots =
              plots.where((p) => p.boundary.length >= 3).toList();
          final center = validPlots.isNotEmpty
              ? LatLng(
                  validPlots.first.centroid[0], validPlots.first.centroid[1])
              : const LatLng(19.9975, 73.7898);

          return FlutterMap(
            options: MapOptions(initialCenter: center, initialZoom: 15),
            children: [
              TileLayer(
                urlTemplate:
                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.farmsetu_app',
              ),
              PolygonLayer(
                polygons: validPlots.map((plot) => _buildPolygon(plot)).toList(),
              ),
              MarkerLayer(
                markers: validPlots
                    .map((plot) => _buildCentroidMarker(context, plot))
                    .toList(),
              ),
            ],
          );
        },
      ),
    );
  }

  Polygon _buildPolygon(Plot plot) {
    final crop = plot.crops.isNotEmpty ? plot.crops.first : null;
    final color =
        crop != null ? _colorFromHex(crop.colorHex) : Colors.grey;
    return Polygon(
      points: plot.boundary.map((p) => LatLng(p[0], p[1])).toList(),
      color: color.withValues(alpha: 0.4),
      borderColor: color,
      borderStrokeWidth: 2,
    );
  }

  Marker _buildCentroidMarker(BuildContext context, Plot plot) {
    final centroid = plot.centroid;
    return Marker(
      point: LatLng(centroid[0], centroid[1]),
      width: 32,
      height: 32,
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => PlotDetailPage(plot: plot)),
          );
        },
        child: const Icon(Icons.info, color: Colors.black87, size: 22),
      ),
    );
  }
}
