import 'dart:convert';
import 'dart:io';
import 'package:heatbeasts/config/constants/api_constants.dart';
import 'package:heatbeasts/config/constants/app_constants.dart';
import 'package:heatbeasts/core/errors/exceptions.dart';
import 'package:heatbeasts/core/services/storage_service.dart';
import 'package:heatbeasts/core/utils/app_logger.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

/// HTTP client wrapper with error handling, authentication, and logging
class ApiClient {
  final String baseUrl;
  final http.Client _httpClient;

  ApiClient({
    String? baseUrl,
    http.Client? httpClient,
  })  : baseUrl = baseUrl ?? ApiConstants.fullBaseUrl,
        _httpClient = httpClient ?? http.Client();

  /// Get storage service for auth tokens
  StorageService? get _storage {
    try {
      return Get.find<StorageService>();
    } catch (_) {
      return null;
    }
  }

  /// Get common headers
  Map<String, String> get _headers {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    final token = _storage?.getAccessToken();
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }

    return headers;
  }

  /// GET request
  Future<dynamic> get(
    String endpoint, {
    Map<String, String>? queryParams,
    Map<String, String>? headers,
  }) async {
    final uri = Uri.parse('$baseUrl$endpoint').replace(
      queryParameters: queryParams,
    );

    AppLogger.debug('GET: $uri');

    try {
      final response = await _httpClient
          .get(uri, headers: {..._headers, ...?headers})
          .timeout(AppConstants.connectionTimeout);

      return _handleResponse(response);
    } on SocketException {
      throw const NetworkException();
    } on http.ClientException {
      throw const NetworkException();
    }
  }

  /// POST request
  Future<dynamic> post(
    String endpoint, {
    dynamic body,
    Map<String, String>? headers,
  }) async {
    final uri = Uri.parse('$baseUrl$endpoint');

    AppLogger.debug('POST: $uri');
    AppLogger.debug('Body: $body');

    try {
      final response = await _httpClient
          .post(
            uri,
            headers: {..._headers, ...?headers},
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(AppConstants.connectionTimeout);

      return _handleResponse(response);
    } on SocketException {
      throw const NetworkException();
    } on http.ClientException {
      throw const NetworkException();
    }
  }

  /// PUT request
  Future<dynamic> put(
    String endpoint, {
    dynamic body,
    Map<String, String>? headers,
  }) async {
    final uri = Uri.parse('$baseUrl$endpoint');

    AppLogger.debug('PUT: $uri');

    try {
      final response = await _httpClient
          .put(
            uri,
            headers: {..._headers, ...?headers},
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(AppConstants.connectionTimeout);

      return _handleResponse(response);
    } on SocketException {
      throw const NetworkException();
    } on http.ClientException {
      throw const NetworkException();
    }
  }

  /// PATCH request
  Future<dynamic> patch(
    String endpoint, {
    dynamic body,
    Map<String, String>? headers,
  }) async {
    final uri = Uri.parse('$baseUrl$endpoint');

    AppLogger.debug('PATCH: $uri');

    try {
      final response = await _httpClient
          .patch(
            uri,
            headers: {..._headers, ...?headers},
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(AppConstants.connectionTimeout);

      return _handleResponse(response);
    } on SocketException {
      throw const NetworkException();
    } on http.ClientException {
      throw const NetworkException();
    }
  }

  /// DELETE request
  Future<dynamic> delete(
    String endpoint, {
    Map<String, String>? headers,
  }) async {
    final uri = Uri.parse('$baseUrl$endpoint');

    AppLogger.debug('DELETE: $uri');

    try {
      final response = await _httpClient
          .delete(uri, headers: {..._headers, ...?headers})
          .timeout(AppConstants.connectionTimeout);

      return _handleResponse(response);
    } on SocketException {
      throw const NetworkException();
    } on http.ClientException {
      throw const NetworkException();
    }
  }

  /// Handle HTTP response and convert to data or throw exception
  dynamic _handleResponse(http.Response response) {
    AppLogger.debug('Response [${response.statusCode}]: ${response.body}');

    final body = response.body.isNotEmpty ? jsonDecode(response.body) : null;

    switch (response.statusCode) {
      case 200:
      case 201:
        return body;
      case 204:
        return null;
      case 400:
        throw ServerException(
          body?['message'] ?? 'Bad request',
          statusCode: 400,
        );
      case 401:
        throw UnauthorizedException(
          body?['message'] ?? 'Unauthorized',
        );
      case 403:
        throw ForbiddenException(
          body?['message'] ?? 'Forbidden',
        );
      case 404:
        throw NotFoundException(
          body?['message'] ?? 'Not found',
        );
      case 422:
        throw ValidationException(
          body?['message'] ?? 'Validation failed',
          errors: body?['errors'] != null
              ? Map<String, List<String>>.from(
                  (body['errors'] as Map).map(
                    (key, value) => MapEntry(
                      key.toString(),
                      (value as List).map((e) => e.toString()).toList(),
                    ),
                  ),
                )
              : null,
        );
      case 500:
      case 502:
      case 503:
        throw ServerException(
          body?['message'] ?? 'Server error',
          statusCode: response.statusCode,
        );
      default:
        throw ServerException(
          body?['message'] ?? 'Unknown error',
          statusCode: response.statusCode,
        );
    }
  }

  /// Close the HTTP client
  void dispose() {
    _httpClient.close();
  }
}
