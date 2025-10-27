import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../exceptions/api_exception.dart';

class LoadingController extends AsyncNotifier<dynamic> {
  @override
  FutureOr<dynamic> build() => null;

  setLoading() => state = const AsyncLoading();

  setData(data) => state = AsyncData(data);

  setError(error) => state = AsyncError(error, StackTrace.current);
}

final loadingControllerProvider =
AsyncNotifierProvider<LoadingController, dynamic>(
  LoadingController.new,
);

class LoadingStateInterceptor implements Interceptor {
  final Ref ref;

  LoadingStateInterceptor(this.ref);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    ref.read(loadingControllerProvider.notifier).setLoading();
    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    ref.read(loadingControllerProvider.notifier).setData(response);
    return handler.next(response);
  }

  @override
  void onError(DioException error, ErrorInterceptorHandler handler) {
    String? errorMessage = _getErrorMessage(error.response);

    if (errorMessage != null) {
      ref.read(loadingControllerProvider.notifier).setError(errorMessage);
      return handler.next(error);
    }

    ref.read(loadingControllerProvider.notifier).setError(ApiException.fromDioError(error));

    return handler.next(error);
  }

  _getErrorMessage(Response<dynamic>? response){
    if(response?.data != null){
      if(response?.data['errore'] != null){
        return response?.data['errore'];
      } else if(response?.data['message'] != null){
        return response?.data['message'];
      }
    }
  }
}
