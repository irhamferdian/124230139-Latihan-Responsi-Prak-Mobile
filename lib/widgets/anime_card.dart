import 'package:flutter/material.dart';
import '../models/anime_model.dart';

class AnimeCard extends StatelessWidget {
  final Anime anime;
  final VoidCallback onTap;

  const AnimeCard({super.key, required this.anime, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            Image.network(anime.imageUrl, height: 180, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(anime.title,
                  maxLines: 2, overflow: TextOverflow.ellipsis),
            ),
            Text("⭐ ${anime.score}")
          ],
        ),
      ),
    );
  }
}
