import 'package:dio/dio.dart';

sealed class ApiException implements Exception {
  ApiException({
    required this.message,
    this.code,
  });

  final String message;
  final int? code;

  @override
  String toString() {
    return message;
  }

  factory ApiException.fromDioError(DioException error) {
    switch (error.response?.statusCode) {
      case 404:
        return NotFoundException();
      case 401:
        return UnauthorizedException();
      case 403:
        return ForbiddenException();
      case 405:
        return MethodNotAllowedException();
      default:
        return ConnectionException();
    }
  }
}

class NotFoundException extends ApiException {
  NotFoundException() : super(message: 'Not Found', code: 404);
}

class UnauthorizedException extends ApiException {
  UnauthorizedException() : super(message: 'Unauthorized', code: 401);
}

class ForbiddenException extends ApiException {
  ForbiddenException() : super(message: 'Forbidden', code: 403);
}

class MethodNotAllowedException extends ApiException {
  MethodNotAllowedException() : super(message: 'Method Not Allowed', code: 405);
}

class ConnectionException extends ApiException {
  ConnectionException() : super(message: 'Connection Error');
}

