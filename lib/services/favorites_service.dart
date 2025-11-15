import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/anime_model.dart';

class FavoritesService {
  static List<String> _favRaw = [];
  static List<Anime> favorites = [];

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _favRaw = prefs.getStringList("favorites") ?? [];
    favorites = _favRaw
        .map((e) => Anime.fromJson(json.decode(e)))
        .toList();
  }

  static Future<void> addFavorite(Anime anime) async {
    favorites.add(anime);
    _save();
  }

  static Future<void> removeFavorite(int malId) async {
    favorites.removeWhere((a) => a.malId == malId);
    _save();
  }

  static bool isFavorite(int malId) {
    return favorites.any((a) => a.malId == malId);
  }

  static List<Anime> getFavoriteList() {
    return favorites;
  }

  static Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    _favRaw = favorites.map((a) => json.encode({
      "mal_id": a.malId,
      "title": a.title,
      "score": a.score,
      "synopsis": a.synopsis,
      "images": {"jpg": {"image_url": a.imageUrl}}
    })).toList();
    prefs.setStringList("favorites", _favRaw);
  }
}
