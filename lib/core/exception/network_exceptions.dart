import 'dart:io';

import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'intl_exception.dart';
part 'network_exceptions.freezed.dart';

@freezed
sealed class NetworkExceptions with _$NetworkExceptions {
  const factory NetworkExceptions.requestCancelled() = _RequestCancelled;
  const factory NetworkExceptions.unauthorisedRequest() = _UnauthorisedRequest;
  const factory NetworkExceptions.badRequest() = _BadRequest;
  const factory NetworkExceptions.notFound() = _NotFound;
  const factory NetworkExceptions.methodNotAllowed() = _MethodNotAllowed;
  const factory NetworkExceptions.notAcceptable() = _NotAcceptable;
  const factory NetworkExceptions.connectionTimeout() = _ConnectionTimeout;
  const factory NetworkExceptions.receiveTimeout() = _ReceiveTimeout;
  const factory NetworkExceptions.sendTimeout() = _SendTimeout;
  const factory NetworkExceptions.requestTimeout() = _RequestTimeout;
  const factory NetworkExceptions.conflict() = _Conflict;
  const factory NetworkExceptions.internalServerError() = _InternalServerError;
  const factory NetworkExceptions.serviceUnavailable() = _ServiceUnavailable;
  const factory NetworkExceptions.noInternetConnection() =
      _NoInternetConnection;
  const factory NetworkExceptions.formatException() = _FormatException;
  const factory NetworkExceptions.unableToProcess() = _UnableToProcess;
  const factory NetworkExceptions.defaultError() = _DefaultError;
  const factory NetworkExceptions.unexpectedError() = _UnexpectedError;
  const factory NetworkExceptions.preconditionFailed() = _PreconditionFailed;
  const factory NetworkExceptions.forbidden() = _Forbidden;
  const factory NetworkExceptions.tooManyRequest() = _TooManyRequest;
  const factory NetworkExceptions.unprocessableEntity() = _UnprocessableEntity;
}

extension DioToNetworkException on DioException {
  NetworkExceptions toNetworkException() {
    switch (type) {
      // -------------------------------------------------------------
      // CANCELLATION
      // -------------------------------------------------------------
      case DioExceptionType.cancel:
        return const NetworkExceptions.requestCancelled();

      // -------------------------------------------------------------
      // TIMEOUTS
      // -------------------------------------------------------------
      case DioExceptionType.connectionTimeout:
        return const NetworkExceptions.connectionTimeout();

      case DioExceptionType.sendTimeout:
        return const NetworkExceptions.sendTimeout();

      case DioExceptionType.receiveTimeout:
        return const NetworkExceptions.receiveTimeout();

      // -------------------------------------------------------------
      // BAD CERTIFICATE
      // -------------------------------------------------------------
      case DioExceptionType.badCertificate:
        return const NetworkExceptions.unableToProcess();

      // -------------------------------------------------------------
      // BAD RESPONSE → CHECK STATUS CODES
      // -------------------------------------------------------------
      case DioExceptionType.badResponse:
        final statusCode = response?.statusCode ?? 0;
        switch (statusCode) {
          case 400:
            return const NetworkExceptions.badRequest();
          case 401:
            return const NetworkExceptions.unauthorisedRequest();
          case 403:
            return const NetworkExceptions.forbidden();
          case 404:
            return const NetworkExceptions.notFound();
          case 408:
            return const NetworkExceptions.requestTimeout();
          case 409:
            return const NetworkExceptions.conflict();
          case 412:
            return const NetworkExceptions.preconditionFailed();
          case 422:
            return const NetworkExceptions.unprocessableEntity();
          case 429:
            return const NetworkExceptions.tooManyRequest();
          case 500:
            return const NetworkExceptions.internalServerError();
          case 503:
            return const NetworkExceptions.serviceUnavailable();
          default:
            return const NetworkExceptions.defaultError();
        }

      // -------------------------------------------------------------
      // CONNECTION ERROR (SocketException / Network)
      // -------------------------------------------------------------
      case DioExceptionType.connectionError:
        if (error is SocketException) {
          return const NetworkExceptions.noInternetConnection();
        }
        return const NetworkExceptions.unexpectedError();

      // -------------------------------------------------------------
      // UNKNOWN (Dart side errors)
      // -------------------------------------------------------------
      case DioExceptionType.unknown:
        if (error is SocketException) {
          return const NetworkExceptions.noInternetConnection();
        } else if (error is FormatException) {
          return const NetworkExceptions.formatException();
        } else {
          return const NetworkExceptions.unexpectedError();
        }
    }
  }
}
