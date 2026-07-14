import 'package:equatable/equatable.dart';

// repositories return Either<Failure, T> instead of throwing directly
abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No internet connection']);
}

class ApiFailure extends Failure {
  final int? statusCode;
  const ApiFailure(super.message, {this.statusCode});

  factory ApiFailure.fromStatusCode(int code) {
    switch (code) {
      case 401:
        return const ApiFailure('Invalid API key', statusCode: 401);
      case 429:
        return const ApiFailure(
          'Rate limit reached, please try again shortly',
          statusCode: 429,
        );
      case 500:
        return const ApiFailure(
          'Internal server error, please try again later',
          statusCode: 500,
        );
      default:
        return ApiFailure('Server error ($code)', statusCode: code);
    }
  }
}

class LocationPermissionFailure extends Failure {
  const LocationPermissionFailure(
      [super.message = 'Location permission denied']);
}

class ParsingFailure extends Failure {
  const ParsingFailure([super.message = 'Could not read data']);
}

class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Something went wrong']);
}
