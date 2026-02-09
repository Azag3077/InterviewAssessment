import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'interceptor.dart';

// import 'constants.dart';
// import 'interceptor.dart';

class DioClient {
  static final DioClient _instance = DioClient._internal();

  factory DioClient() => _instance;

  static final Dio _dio = Dio();

  static Dio get dio => _dio;

  static String? token;
  static bool shouldCacheToken = false;

  DioClient._internal() {
    _init();
  }

  Future<void> _init() async {
    _dio.options = BaseOptions(
      baseUrl: 'baseUrl',
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    );

    _dio.interceptors
      ..add(PrettyDioLogger(requestBody: true, enabled: kDebugMode))
      ..add(CustomInterceptor());
  }
}
