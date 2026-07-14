import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_theme.dart';
import '../cubit/weather_cubit.dart';
import '../cubit/weather_state.dart';

// used on both farm + plot detail pages, loads itself on init
class WeatherCard extends StatefulWidget {
  final double latitude;
  final double longitude;

  const WeatherCard({
    super.key,
    required this.latitude,
    required this.longitude,
  });

  @override
  State<WeatherCard> createState() => _WeatherCardState();
}

class _WeatherCardState extends State<WeatherCard> {
  @override
  void initState() {
    super.initState();
    context.read<WeatherCubit>().loadWeather(
          latitude: widget.latitude,
          longitude: widget.longitude,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocBuilder<WeatherCubit, WeatherState>(
          builder: (context, state) {
            if (state is WeatherLoading || state is WeatherInitial) {
              return const SizedBox(
                height: 80,
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (state is WeatherError) {
              return Column(
                children: [
                  Text(
                    state.message,
                    style: const TextStyle(color: AppColors.error),
                  ),
                  TextButton(
                    onPressed: () => context.read<WeatherCubit>().loadWeather(
                          latitude: widget.latitude,
                          longitude: widget.longitude,
                        ),
                    child: const Text('Retry'),
                  ),
                ],
              );
            }
            final weather = (state as WeatherLoaded).weather;
            return Row(
              children: [
                Image.network(
                  'https://openweathermap.org/img/wn/${weather.iconCode}@2x.png',
                  width: 56,
                  height: 56,
                  errorBuilder: (_, __, ___) =>
                      const Icon(Icons.cloud, size: 40),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${weather.tempCelsius.toStringAsFixed(1)}°C · ${weather.condition}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text(
                        '${weather.description} · Humidity ${weather.humidity.toStringAsFixed(0)}% · Wind ${weather.windSpeed.toStringAsFixed(1)} m/s',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
