import 'package:dio/dio.dart';

extension DioErrorMessage on DioException {
  
  String get errorMessage {
    switch (type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return "Couldn't reach the server. Check your connection.";
      default:
        final code = response?.statusCode;
        if (code != null) return 'Server error ($code). Please try again.';
        return 'Network error. Please try again.';
    }
  }
}
