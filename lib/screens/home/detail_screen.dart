import 'package:flutter/material.dart';
import '../../models/anime_model.dart';
import '../../services/favorites_service.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late Anime anime;
  bool isFav = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    anime = ModalRoute.of(context)!.settings.arguments as Anime;
    isFav = FavoritesService.isFavorite(anime.malId);
  }

  void toggleFavorite() {
    setState(() {
      if (isFav) {
        FavoritesService.removeFavorite(anime.malId);
        isFav = false;
      } else {
        FavoritesService.addFavorite(anime);
        isFav = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(anime.title),
        actions: [
          IconButton(
            icon: Icon(
              Icons.favorite,
              color: isFav ? Colors.red : Colors.white,
            ),
            onPressed: toggleFavorite,
          )
        ],
      ),
      body: ListView(
  padding: const EdgeInsets.all(16),
  children: [
    ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        anime.imageUrl,
        height: 350,
        fit: BoxFit.cover,
      ),
    ),
    const SizedBox(height: 16),

    Text(
      anime.title,
      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
    ),
    const SizedBox(height: 8),

    Row(
      children: [
        const Icon(Icons.star, color: Colors.amber),
        const SizedBox(width: 4),
        Text(
          anime.score.toString(),
          style: const TextStyle(fontSize: 16),
        ),
      ],
    ),

    const SizedBox(height: 16),
    const Text(
      "Sinopsis",
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    ),
    const SizedBox(height: 8),

    Text(
      anime.synopsis.isNotEmpty ? anime.synopsis : "Tidak ada sinopsis.",
      style: const TextStyle(fontSize: 14, height: 1.4, color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
