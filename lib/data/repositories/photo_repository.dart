import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/photo.dart';

class PhotoRepository {
  PhotoRepository({http.Client? client}) : _client = client ?? http.Client();

  static const String _photosEndpoint =
      'https://jsonplaceholder.typicode.com/photos';

  final http.Client _client;

  Future<List<Photo>> fetchPhotos({int limit = 20}) async {
    final uri = Uri.parse(_photosEndpoint);
    final response = await _client.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Gagal mengambil data (kode: ${response.statusCode})');
    }

    final List<dynamic> decoded = jsonDecode(response.body) as List<dynamic>;
    final Iterable<dynamic> sliced = decoded.take(limit);
    return sliced
        .map((dynamic json) => Photo.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
