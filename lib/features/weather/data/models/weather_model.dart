import '../../domain/entities/weather.dart';

class WeatherModel {
  final double tempCelsius;
  final String condition;
  final String description;
  final String iconCode;
  final double humidity;
  final double windSpeed;

  WeatherModel({
    required this.tempCelsius,
    required this.condition,
    required this.description,
    required this.iconCode,
    required this.humidity,
    required this.windSpeed,
  });

  /// Parses OpenWeatherMap's /data/2.5/weather response shape:
  /// { main: { temp, humidity }, weather: [{ main, description, icon }], wind: { speed } }
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final main = json['main'] as Map<String, dynamic>? ?? {};
    final weatherList = json['weather'] as List?;
    final weather = (weatherList != null && weatherList.isNotEmpty)
        ? weatherList.first as Map<String, dynamic>
        : <String, dynamic>{};
    final wind = json['wind'] as Map<String, dynamic>? ?? {};

    return WeatherModel(
      tempCelsius: (main['temp'] as num?)?.toDouble() ?? 0.0,
      condition: weather['main'] as String? ?? 'Unknown',
      description: weather['description'] as String? ?? '',
      iconCode: weather['icon'] as String? ?? '01d',
      humidity: (main['humidity'] as num?)?.toDouble() ?? 0.0,
      windSpeed: (wind['speed'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Weather toEntity() => Weather(
        tempCelsius: tempCelsius,
        condition: condition,
        description: description,
        iconCode: iconCode,
        humidity: humidity,
        windSpeed: windSpeed,
      );
}
