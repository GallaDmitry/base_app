import 'package:base_app/api/interceptors/loading_state_interceptor.dart';
import 'package:base_app/api/interceptors/logger_dio_interceptor.dart';
import 'package:base_app/api/interceptors/token_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final dioProvider = Provider<Dio>(
  (ref) {
    final dio = Dio();

    dio.interceptors.add(TokenInterceptor(ref));
    dio.interceptors.add(LoadingStateInterceptor(ref));

    if (kDebugMode) {
      dio.interceptors.add(LoggerDioInterceptor());
    }
    return dio;
  },
);
