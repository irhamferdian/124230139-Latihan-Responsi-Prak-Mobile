import 'package:flutter/material.dart';
import '../models/anime_model.dart';
import '../services/api_service.dart';

class AnimeProvider extends ChangeNotifier {
  final ApiService _api = ApiService();
  List<Anime> items = [];
  bool loading = false;

  Future<void> loadTopAnime() async {
    loading = true;
    notifyListeners();
    try {
      items = await _api.fetchTopAnime();
    } catch (e) {
      items = [];
      rethrow;
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
