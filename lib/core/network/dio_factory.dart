import 'package:dio/dio.dart';

import 'api_constants.dart';

class DioFactory {
  static Dio create() {
    final dio = Dio();

    dio.options.baseUrl = ApiConstants.baseUrl;
    dio.options.connectTimeout = const Duration(seconds: 10);
    dio.options.receiveTimeout = const Duration(seconds: 10);

    dio.options.headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    return dio;
  }
}