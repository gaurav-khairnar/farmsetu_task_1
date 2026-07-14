import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/network/dio_client.dart';
import '../../domain/entities/weather.dart';
import '../../domain/repositories/weather_repository.dart';
import '../datasources/weather_remote_datasource.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;
  final DioClient dioClient;

  WeatherRepositoryImpl(this.remoteDataSource, this.dioClient);

  @override
  Future<Either<Failure, Weather>> getCurrentWeather({
    required double latitude,
    required double longitude,
  }) async {
    final hasConnection = await dioClient.hasConnection;
    if (!hasConnection) {
      return const Left(NetworkFailure());
    }

    try {
      final model = await remoteDataSource.getCurrentWeather(
        latitude: latitude,
        longitude: longitude,
      );
      return Right(model.toEntity());
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode;
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.connectionError) {
        return const Left(NetworkFailure());
      }
      if (statusCode != null) {
        return Left(ApiFailure.fromStatusCode(statusCode));
      }
      return Left(UnknownFailure(e.message ?? 'Weather request failed'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
