import 'package:flutter/material.dart';
import '../../services/favorites_service.dart';
import '../../models/anime_model.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Anime> favs = [];

  @override
  void initState() {
    super.initState();
    favs = FavoritesService.getFavoriteList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),
      body: favs.isEmpty
    ? const Center(child: Text("Belum ada anime favorite"))
    : ListView.builder(
        itemCount: favs.length,
        itemBuilder: (context, idx) {
          final a = favs[idx];
          return Card(
            color: const Color(0xFF1E1E1E),
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: Image.network(a.imageUrl, width: 50, fit: BoxFit.cover),
              title: Text(a.title),
              subtitle: Text("Score: ${a.score}"),
              onTap: () => Navigator.pushNamed(context, '/detail', arguments: a),
              ),
            );
          }
        ),
    );
  }
}
