import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../app_exception.dart';
import 'base_api_services.dart';

class NetworkApiServices extends BaseApiServices {
  final http.Client _client;
  final bool _ownsClient;

  NetworkApiServices({http.Client? client})
    : _client = client ?? http.Client(),
      _ownsClient = client == null;

  @override
  Future<dynamic> getApi(
    String url, {
    Duration timeout = const Duration(seconds: 30),
  }) => _send(() => _client.get(_uri(url), headers: _headers), timeout);

  @override
  Future<dynamic> postApi(
    dynamic data,
    String url, {
    Duration timeout = const Duration(seconds: 30),
  }) => _send(
    () => _client.post(_uri(url), headers: _headers, body: jsonEncode(data)),
    timeout,
  );

  Map<String, String> get _headers => const {
    'Accept': 'application/json',
    'Content-Type': 'application/json',
  };

  Uri _uri(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
      throw const BadRequestException('The API URL is invalid.');
    }
    return uri;
  }

  Future<dynamic> _send(
    Future<http.Response> Function() request,
    Duration timeout,
  ) async {
    try {
      final response = await request().timeout(timeout);
      return _parseResponse(response);
    } on AppExceptions {
      rethrow;
    } on TimeoutException {
      throw const RequestTimeoutException();
    } on http.ClientException {
      throw const InternetException();
    } on FormatException {
      throw const DataParsingException();
    } catch (_) {
      throw const UnknownException();
    }
  }

  dynamic _parseResponse(http.Response response) {
    final status = response.statusCode;
    if (status >= 200 && status < 300) {
      if (response.bodyBytes.isEmpty) return null;
      try {
        return jsonDecode(utf8.decode(response.bodyBytes));
      } on FormatException {
        throw const DataParsingException();
      }
    }

    switch (status) {
      case 400:
        throw const BadRequestException();
      case 401:
        throw const UnauthorizedException();
      case 403:
        throw const ForbiddenException();
      case 404:
        throw const NotFoundException();
      case 409:
        throw const ConflictException();
      case 429:
        throw const TooManyRequestsException();
      case 500:
        throw const ServerException('The server encountered an error.');
      case 503:
        throw const ServiceUnavailableException();
      default:
        if (status >= 500) throw const ServerException();
        throw UnknownException('Request failed with status $status.');
    }
  }

  void close() {
    if (_ownsClient) _client.close();
  }
}
