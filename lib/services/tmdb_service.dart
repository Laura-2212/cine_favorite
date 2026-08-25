import 'dart:convert';
import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../models/movie.dart';

class TmdbService {
  // =========================
  // BUSCAR FILMES
  // =========================

  static Future<List<Movie>> searchMovies(String query) async {
    try {
      final url = Uri.parse(
        '${ApiConfig.baseUrl}/search/movie'
        '?api_key=${ApiConfig.apiKey}'
        '&query=${Uri.encodeComponent(query)}'
        '&language=pt-BR'
        '&page=1',
      );

      final response = await http.get(url);

      if (response.statusCode != 200) {
        throw Exception(
          'Erro ao buscar filmes: ${response.statusCode}',
        );
      }

      final data = jsonDecode(response.body);

      final List results = data['results'] ?? [];

      return results
          .map(
            (item) => Movie.fromJson(
              item,
              'movie',
            ),
          )
          .toList();
    } catch (e) {
      throw Exception(
        'Erro ao conectar com o TMDB: $e',
      );
    }
  }

  // =========================
  // BUSCAR SÉRIES
  // =========================

  static Future<List<Movie>> searchTv(String query) async {
    try {
      final url = Uri.parse(
        '${ApiConfig.baseUrl}/search/tv'
        '?api_key=${ApiConfig.apiKey}'
        '&query=${Uri.encodeComponent(query)}'
        '&language=pt-BR'
        '&page=1',
      );

      final response = await http.get(url);

      if (response.statusCode != 200) {
        throw Exception(
          'Erro ao buscar séries: ${response.statusCode}',
        );
      }

      final data = jsonDecode(response.body);

      final List results = data['results'] ?? [];

      return results
          .map(
            (item) => Movie.fromJson(
              item,
              'tv',
            ),
          )
          .toList();
    } catch (e) {
      throw Exception(
        'Erro ao conectar com o TMDB: $e',
      );
    }
  }

  // =========================
  // BUSCAR FILMES + SÉRIES
  // =========================

  static Future<List<Movie>> searchAll(String query) async {
    final filmes = await searchMovies(query);
    final series = await searchTv(query);

    return [
      ...filmes,
      ...series,
    ];
  }
}