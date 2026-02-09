import 'package:dio/dio.dart';

class CustomInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.queryParameters['key'] = 'a2396e2547cb476082e110537260902';
    super.onRequest(options, handler);
  }
}
