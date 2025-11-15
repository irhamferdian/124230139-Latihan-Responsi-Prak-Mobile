import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/anime_model.dart';

class ApiService {
  static const String baseUrl = 'https://api.jikan.moe/v4';

  Future<List<Anime>> fetchTopAnime({int page = 1}) async {
    final uri = Uri.parse('$baseUrl/top/anime?page=$page');
    final res = await http.get(uri);

    if (res.statusCode != 200) {
      throw Exception('Failed to fetch top anime: ${res.statusCode}');
    }

    final Map<String, dynamic> body = json.decode(res.body);
    final List data = body['data'] as List<dynamic>;
   
    return data.map((e) {
     
      if (e['attributes'] != null) {
        final attrs = Map<String, dynamic>.from(e['attributes']);
        
        attrs['mal_id'] = e['mal_id'] ?? e['malId'] ?? attrs['mal_id'];
        attrs['images'] = e['images'] ?? attrs['images'];
        return Anime.fromJson(attrs);
      }
      return Anime.fromJson(e as Map<String, dynamic>);
    }).toList();
  }
}
