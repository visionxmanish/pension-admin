// core/network/dio_client.dart
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pension_admin/constants/api_constants.dart';
import 'package:pension_admin/core/exception/network_exceptions.dart';
import 'package:pension_admin/core/storage/shared_pref_provider.dart';

class DioClient {
  final Dio _dio;

  DioClient._internal(this._dio);

  static DioClient? _instance;

  static DioClient get instance {
    _instance ??= DioClient._create();
    return _instance!;
  }

  static DioClient _create() {
    final dio = Dio();

    dio.options = BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 15),
      headers: {
        'accept': 'application/json',
        'content-type': 'application/json',
      },
    );

    dio.interceptors.addAll([_AuthInterceptor(), _LoggingInterceptor()]);

    return DioClient._internal(dio);
  }

  Future<T> _safeRequest<T>(Future<Response> Function() request) async {
    try {
      final response = await request();
      return response.data;
    } on DioException catch (e) {
      throw e.toNetworkException();
    }
  }

  Future<dynamic> get(String uri) {
    return _safeRequest(() => _dio.get(uri));
  }

  Future<dynamic> post(String uri, {dynamic data}) {
    return _safeRequest(() => _dio.post(uri, data: data));
  }

  Future<dynamic> delete(String uri) {
    return _safeRequest(() => _dio.delete(uri));
  }

  Future<dynamic> upload(String uri, File file) {
    return _safeRequest(() async {
      final formData = FormData.fromMap({
        "file": await MultipartFile.fromFile(file.path),
      });

      return _dio.post(uri, data: formData);
    });
  }
}

class _AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, handler) async {
    final token = SharedPrefProvider.instance.getString("token") ?? "";

    if (token.isNotEmpty) {
      options.headers["Authorization"] = "Bearer $token";
    }

    handler.next(options);
  }
}

class _LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, handler) {
    debugPrint("➡️ ${options.method} ${options.path}");
    handler.next(options);
  }

  @override
  void onResponse(Response response, handler) {
    debugPrint("✅ ${response.statusCode}");
    handler.next(response);
  }

  @override
  void onError(DioException err, handler) {
    debugPrint("❌ ${err.message}");
    handler.next(err);
  }
}
