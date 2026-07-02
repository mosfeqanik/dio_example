import 'package:dio/dio.dart';

import '../models/album_model.dart';

class ApiService {
  ApiService({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: 'https://jsonplaceholder.typicode.com',
                connectTimeout: const Duration(seconds: 10),
                receiveTimeout: const Duration(seconds: 10),
                responseType: ResponseType.json,
                headers: {'Accept': 'application/json'},
              ),
            );

  final Dio _dio;

  Future<List<Album>> fetchAlbums() async {
    try {
      final response = await _dio.get<List<dynamic>>('/albums');
      final data = response.data ?? const [];
      return data
          .whereType<Map<String, dynamic>>()
          .map(Album.fromJson)
          .toList(growable: false);
    } on DioException catch (e) {
      throw Exception(
        'Failed to load albums: ${e.message ?? e.type.name}',
      );
    }
  }
}