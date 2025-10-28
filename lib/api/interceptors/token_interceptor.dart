import 'package:base_app/env/env.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final tokenProvider = StateProvider<String?>((ref) => Env.theMovieDbApiKey);

class TokenInterceptor implements Interceptor {
  final Ref ref;

  TokenInterceptor(this.ref);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['Content-Type'] = 'application/json';
    options.headers['Accept'] = 'application/json';
    final token = ref.read(tokenProvider);
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    if (options.data != null) {
      //options.data = {
      //  ...?options.data, // Cast to Map<String, dynamic>
      //  'app': {
      //    'platform': Platform.operatingSystem,
      //    'version': version,
      //  }
      //} as Map<String, dynamic>;
    }

    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    return handler.next(err);
  }
}
