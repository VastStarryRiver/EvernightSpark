import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_config.dart';

class ApiException implements Exception {
  ApiException(this.message, {this.statusCode, this.body});

  final String message;
  final int? statusCode;
  final String? body;

  @override
  String toString() {
    if (statusCode == null) {
      return message;
    }
    return '$message ($statusCode)';
  }
}

class ApiClient {
  ApiClient(this.config, {http.Client? client}) : _client = client ?? http.Client();

  final ApiConfig config;
  final http.Client _client;

  static const _headers = {
    'Content-Type': 'application/json; charset=utf-8',
    'Accept': 'application/json',
  };

  Future<Object?> get(String path, {Map<String, String>? query}) {
    return _send('GET', path, query: query);
  }

  Future<Object?> post(String path, Object? body) {
    return _send('POST', path, body: body);
  }

  Future<Object?> _send(
    String method,
    String path, {
    Map<String, String>? query,
    Object? body,
  }) async {
    final uri = _uri(path, query);
    final http.Response response;
    switch (method) {
      case 'GET':
        response = await _client.get(uri, headers: _headers);
      case 'POST':
        response = await _client.post(
          uri,
          headers: _headers,
          body: jsonEncode(body),
        );
      default:
        throw ApiException('不支持的方法 $method');
    }
    if (response.statusCode < 200 || response.statusCode > 299) {
      throw ApiException(
        '请求失败',
        statusCode: response.statusCode,
        body: response.body,
      );
    }
    if (response.body.isEmpty) {
      throw ApiException('响应正文为空', statusCode: response.statusCode);
    }
    try {
      return jsonDecode(response.body);
    } on FormatException {
      throw ApiException(
        '响应不是 JSON',
        statusCode: response.statusCode,
        body: response.body,
      );
    }
  }

  Uri _uri(String path, Map<String, String>? query) {
    final baseUrl = config.baseUrl.trim();
    if (baseUrl.isEmpty) {
      throw ApiException('HTTPS 根地址为空');
    }
    if (!baseUrl.startsWith('https://')) {
      throw ApiException('根地址必须以 https:// 开头');
    }
    final base = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;
    final normalizedPath = path.startsWith('/') ? path : '/$path';
    return Uri.parse('$base$normalizedPath').replace(
      queryParameters: query == null || query.isEmpty ? null : query,
    );
  }
}
