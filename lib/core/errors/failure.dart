import 'package:dio/dio.dart';

abstract class Failure {
  final String errMessage;

  Failure({required this.errMessage});
}

class ServerFailure extends Failure {
  ServerFailure({required super.errMessage});

  factory ServerFailure.fromDioError(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure(errMessage: 'Connection timeout with ApiServer');
      case DioExceptionType.sendTimeout:
        return ServerFailure(errMessage: 'send Timeout with ApiServer');

      case DioExceptionType.receiveTimeout:
        return ServerFailure(errMessage: 'Receive Timeout with ApiServer');

      case DioExceptionType.badCertificate:
        return ServerFailure(
          errMessage: 'Security certificate error. Please try again later.',
        );
      case DioExceptionType.badResponse:
        return ServerFailure.fromStatusCode(
          dioError.response!.statusCode!,
          dioError.response!.data,
        );
      case DioExceptionType.cancel:
        return ServerFailure(errMessage: 'Request to Server was canceled');
      case DioExceptionType.connectionError:
        return ServerFailure(
          errMessage:
              'Connection error. Please check your internet connection.',
        );

      case DioExceptionType.unknown:
        return ServerFailure(
          errMessage: 'Unexpected error occurred. Please try again.',
        );
    }
  }

  factory ServerFailure.fromStatusCode(int statusCode, dynamic response) {
    if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
      return ServerFailure(errMessage: response['error']['message']);
    } else if (statusCode == 404) {
      return ServerFailure(
        errMessage: 'Your request not found, Please try later!',
      );
    } else if (statusCode == 500) {
      return ServerFailure(
        errMessage: 'Internal Server Error, Please try later!',
      );
    } else {
      return ServerFailure(
        errMessage: 'Error $statusCode: Please try again later',
      );
    }
  }
}
