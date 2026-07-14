
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../../../../core/network/dio_client.dart';
import '../models/weather_model.dart';

abstract class WeatherRemoteDataSource {
  Future<WeatherModel> getCurrentWeather({
    required double latitude,
    required double longitude,
  });
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final DioClient client;
  static const _baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  WeatherRemoteDataSourceImpl(this.client);

  @override
  Future<WeatherModel> getCurrentWeather({
    required double latitude,
    required double longitude,
  }) async {
    final apiKey = dotenv.env['OPENWEATHER_API_KEY'] ?? '';

    // not catching errors here on purpose, repository handles that
    final response = await client.dio.get(
      _baseUrl,
      queryParameters: {
        'lat': latitude,
        'lon': longitude,
        'appid': apiKey,
        'units': 'metric',
      },
    );
    return WeatherModel.fromJson(response.data as Map<String, dynamic>);
  }
}
