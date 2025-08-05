import 'package:dio/dio.dart';

abstract class Failure {
  final String message;

  Failure(this.message);

  // @override
  // String toString() => 'Failure(message: $message)';
}

class ServerFailure extends Failure {
  ServerFailure(super.message);

  factory ServerFailure.fromExceptionError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure('Connection timeout with Api Server');
      case DioExceptionType.sendTimeout:
        return ServerFailure('Send timeout with Api Server');
      case DioExceptionType.receiveTimeout:
        return ServerFailure('Receive timeout with Api Server');
      case DioExceptionType.badCertificate:
        return ServerFailure('Bad Certificate with Api Server');
      case DioExceptionType.badResponse:
        return ServerFailure.formResponse(
            e.response!.statusCode!, e.response!.data);
      case DioExceptionType.cancel:
        return ServerFailure('Request to ApiServer was canceld');
      case DioExceptionType.connectionError:
        return ServerFailure('connection Error with ApiServer');
      case DioExceptionType.unknown:
        if (e.message!.contains('SocketException')) {
          return ServerFailure('No Internet Connection');
        }
        return ServerFailure('Unexpected Error, Please try again!');
      default:
        return ServerFailure('Opps There was an Error, Please try again');
    }
  }
  factory ServerFailure.formResponse(int statusCode, dynamic response) {
    if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
      return ServerFailure(response['error']['message']);
    } else if (statusCode == 404) {
      return ServerFailure('Your request was not found, Please try later!');
    } else if (statusCode == 500) {
      return ServerFailure('There is a problem with server, Please try later!');
    } else {
      return ServerFailure('Opps There was an Error, Please try again');
    }
  }
}

class CacheFailure extends Failure {
  CacheFailure(super.message);
}

class NetworkFailure extends Failure {
  NetworkFailure(super.message);
}
