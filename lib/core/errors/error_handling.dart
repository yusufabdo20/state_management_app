import 'package:dio/dio.dart';
import 'package:state_management_app/core/errors/failures.dart';

class ErrorHandling {
  static Failure handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionError:
        return NetworkFailure();

      case DioExceptionType.sendTimeout:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
        return ServerFailure(message: "Time out , Try again");

      case DioExceptionType.badResponse:
        return handleBadResponse(e);

      case DioExceptionType.cancel:
        return ServerFailure(message: "Canceled");

      default:
        return UnExpectedFailure();
    }
  }

  static Failure handleBadResponse(DioException error) {
    final statusCode = error.response?.statusCode;
    final data = error.response?.data;
    switch (statusCode) {
      case 400:
        return ServerFailure(message: data?['message'] ?? 'Bad Request');

      case 401:
        return UnauthorizedFailure();

      case 403:
        return ServerFailure(message: 'Forbidden request. ');

      case 404:
        return NotFoundFailure();

      case 500:
        return ServerFailure(message: 'Server error. Try again later.');

      default:
        return ServerFailure(
          message: data?['message'] ?? 'Unexpected error occurred',
        );
    }
  }
}
