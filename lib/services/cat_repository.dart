import 'dart:async';
import 'dart:convert';

import 'package:cat_tinder/models/breed.dart';
import 'package:cat_tinder/models/cat.dart';
import 'package:http/http.dart' as http;

class CatApiException implements Exception {
  final int statusCode;
  final String body;

  const CatApiException(this.statusCode, this.body);

  @override
  String toString() => 'Server error ($statusCode): $body';
}

class CatRepository {
  CatRepository({required this._apiKey, http.Client? client})
    : _client = client ?? http.Client();

  static const _host = 'api.thecatapi.com';

  final http.Client _client;
  final String _apiKey;

  Future<List<Cat>> getRandomCats({int limit = 10}) async {
    final items = await _getList('/v1/images/search', {
      'limit': '$limit',
      'has_breeds': '1',
    });

    final cats = <Cat>[];
    for (final item in items) {
      try {
        cats.add(Cat.fromJson(item));
      } on FormatException {
        continue;
      }
    }
    return cats;
  }

  Future<List<Breed>> getBreeds({int limit = 100}) async {
    final items = await _getList('/v1/breeds', {'limit': '$limit'});
    return items.map(Breed.fromJson).toList();
  }

  Future<List<Map<String, dynamic>>> _getList(
    String path,
    Map<String, String> query,
  ) async {
    final response = await _client
        .get(Uri.https(_host, path, query), headers: {'x-api-key': _apiKey})
        .timeout(const Duration(seconds: 15));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw CatApiException(response.statusCode, response.body);
    }

    final data = jsonDecode(utf8.decode(response.bodyBytes));
    if (data is! List) {
      throw FormatException('Expected a list, got ${data.runtimeType}');
    }
    return data.whereType<Map<String, dynamic>>().toList();
  }

  void close() => _client.close();
}
