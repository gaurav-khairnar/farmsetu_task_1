import 'package:equatable/equatable.dart';

class Weather extends Equatable {
  final double tempCelsius;
  final String condition;
  final String description;
  final String iconCode;
  final double humidity;
  final double windSpeed;

  const Weather({
    required this.tempCelsius,
    required this.condition,
    required this.description,
    required this.iconCode,
    required this.humidity,
    required this.windSpeed,
  });

  @override
  List<Object?> get props => [tempCelsius, condition, iconCode];
}
