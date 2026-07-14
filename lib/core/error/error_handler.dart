import 'package:dio/dio.dart';
import 'exceptions.dart';
import 'failures.dart';

/// Maps Exceptions (like DioException) to Domain Failures.
class ErrorHandler {
  static Failure handle(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.connectionError:
          return const NetworkFailure();
        case DioExceptionType.badResponse:
          return ServerFailure(
            error.response?.data?['message'] ?? 'Server Error',
          );
        default:
          return const ServerFailure();
      }
    } else if (error is ServerException) {
      return ServerFailure(error.message);
    } else if (error is CacheException) {
      return CacheFailure(error.message);
    } else if (error is NetworkException) {
      return NetworkFailure(error.message);
    }
    return const ServerFailure('Unknown error occurred');
  }
}
