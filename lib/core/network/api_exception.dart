import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;

  const ApiException({
    required this.message,
    this.statusCode,
    this.data,
  });

  factory ApiException.fromDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiException(
          message: 'Connection timeout. Please try again.',
          statusCode: 408,
        );
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final data = error.response?.data;
        String message = 'Something went wrong';

        if (data is Map<String, dynamic>) {
          message = data['message'] ?? data['error'] ?? message;
        }

        return ApiException(
          message: message,
          statusCode: statusCode,
          data: data,
        );
      case DioExceptionType.cancel:
        return const ApiException(message: 'Request was cancelled');
      case DioExceptionType.connectionError:
        return const ApiException(
          message: 'No internet connection. Please check your network.',
        );
      default:
        return const ApiException(message: 'Something went wrong');
    }
  }

  @override
  String toString() => 'ApiException(message: $message, statusCode: $statusCode)';
}

class CacheException implements Exception {
  final String message;
  const CacheException({this.message = 'Cache error occurred'});
}

class InvalidCredentialsException implements Exception {
  final String message;
  final int statusCode;

  const InvalidCredentialsException({
    this.message = 'Username atau password salah',
    this.statusCode = 401,
  });

  @override
  String toString() => 'InvalidCredentialsException(message: $message)';
}
