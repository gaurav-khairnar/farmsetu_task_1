import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/weather_repository.dart';
import 'weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  final WeatherRepository repository;

  WeatherCubit(this.repository) : super(WeatherInitial());

  Future<void> loadWeather({
    required double latitude,
    required double longitude,
  }) async {
    emit(WeatherLoading());
    final result = await repository.getCurrentWeather(
      latitude: latitude,
      longitude: longitude,
    );
    result.match(
      (failure) => emit(WeatherError(failure.message)),
      (weather) => emit(WeatherLoaded(weather)),
    );
  }
}
