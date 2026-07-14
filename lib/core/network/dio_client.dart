import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';

// shared dio instance so every datasource isn't setting its own timeouts
class DioClient {
  final Dio dio;

  DioClient()
      : dio = Dio(
          BaseOptions(
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
          ),
        );

  // check this before firing a request so we can show "no internet"
  // instead of waiting on a timeout
  Future<bool> get hasConnection async {
    final result = await Connectivity().checkConnectivity();
    return !result.contains(ConnectivityResult.none);
  }
}
