import 'package:dio/dio.dart';

abstract class Failure implements Exception {
  final String message;

  const Failure(this.message);

  @override
  String toString() => message;
}

class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

class UnknownFailure extends Failure {
  const UnknownFailure(super.message);
}

Failure handleDioException(DioException exception) {
  switch (exception.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return const NetworkFailure(
        'Connection timeout. Please try again.',
      );

    case DioExceptionType.connectionError:
      return const NetworkFailure(
        'No internet connection.',
      );

    case DioExceptionType.badResponse:
      return ServerFailure(
        'Server error: ${exception.response?.statusCode}',
      );

    default:
  return UnknownFailure(
    'Dio error: ${exception.type}\n'
    'Message: ${exception.message}\n'
    'Error: ${exception.error}',
  );
  }
}