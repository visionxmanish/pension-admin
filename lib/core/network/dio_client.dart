import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pension_admin/constants/api_constants.dart';
import 'package:pension_admin/core/exception/network_exceptions.dart';
import 'package:pension_admin/core/storage/shared_pref_provider.dart';

class DioClient {
  DioClient._() {
    _setupDio();
  }

  final Dio _dio = Dio();
  static final DioClient _instance = DioClient._();
  static DioClient get instance => _instance;

  void _setupDio() {
    _dio.options = BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      headers: {
        'accept': 'application/json',
        'content-type': 'application/json',
      },
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          String? token = SharedPrefProvider.instance.getString("token") ?? "";

          if (token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }

          return handler.next(options);
        },
        onResponse: (response, handler) {
          return handler.next(response);
        },
        onError: (DioException error, handler) {
          return handler.next(error);
        },
      ),
    );
  }

  //-----------------------------------------------------------
  // GET
  //-----------------------------------------------------------
  Future<dynamic> get(
    String uri, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.get(
        uri,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response.data;
    } on DioException catch (e) {
      throw e.toNetworkException();
    }
  }

  //-----------------------------------------------------------
  // POST
  //-----------------------------------------------------------
  Future<dynamic> post(
    String uri, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.post(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response.data;
    } on DioException catch (e) {
      throw e.toNetworkException();
    }
  }

  //-----------------------------------------------------------
  // UPLOAD
  //-----------------------------------------------------------
  Future<dynamic> uploadData(String urlPath, File file) async {
    try {
      FormData formData = FormData.fromMap({
        "file": await MultipartFile.fromFile(
          file.path,
          filename: file.uri.pathSegments.last,
        ),
      });

      final response = await _dio.post(urlPath, data: formData);
      return response.data;
    } on DioException catch (e) {
      throw e.toNetworkException();
    }
  }

  //-----------------------------------------------------------
  // DELETE
  //-----------------------------------------------------------
  Future<dynamic> delete(
    String uri, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.delete(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response.data;
    } on DioException catch (e) {
      debugPrint(e.toString());
      throw e.toNetworkException();
    }
  }
}
