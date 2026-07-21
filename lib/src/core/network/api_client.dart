import 'package:dio/dio.dart';

import 'api_exception.dart';

class ApiClient {
  ApiClient(this._dio);

  final Dio _dio;

  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    T Function(dynamic json)? parser,
  }) async {
    try {
      final response = await _dio.get<dynamic>(
        path,
        queryParameters: queryParameters,
      );
      return _parse(response.data, parser);
    } on DioException catch (error) {
      throw _map(error);
    }
  }

  Future<T> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic json)? parser,
  }) async {
    try {
      final response = await _dio.post<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return _parse(response.data, parser);
    } on DioException catch (error) {
      throw _map(error);
    }
  }

  T _parse<T>(dynamic data, T Function(dynamic json)? parser) {
    if (parser != null) {
      return parser(data);
    }

    return data as T;
  }

  ApiException _map(DioException error) {
    final response = error.response;
    final statusCode = response?.statusCode;
    final uri = error.requestOptions.uri;
    final fallback = error.message ?? 'Request failed';

    return ApiException(
      message: response?.data is Map<String, dynamic> &&
              response?.data['message'] is String
          ? response?.data['message'] as String
          : fallback,
      statusCode: statusCode,
      uri: uri,
    );
  }
}
