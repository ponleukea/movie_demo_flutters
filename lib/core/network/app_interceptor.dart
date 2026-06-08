import 'package:dio/dio.dart';

class AppInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // You can add headers or modify the request here
    options.headers['Authorization'] = 'Bearer your_token_here';
    options.headers['X-App-Platform'] = 'mobile';
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // You can handle the response here
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // You can handle errors here
    handler.next(err);
  }
}
