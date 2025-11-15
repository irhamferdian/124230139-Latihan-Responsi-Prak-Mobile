class Anime {
  final int malId;
  final String title;
  final String imageUrl;
  final double score;
  final String synopsis;

  Anime({
    required this.malId,
    required this.title,
    required this.imageUrl,
    required this.score,
    required this.synopsis,
  });

  factory Anime.fromJson(Map<String, dynamic> json) {
    
    final int id = json['mal_id'] ?? (json['node']?['id'] ?? 0);
    
    String img = '';
    if (json['images'] != null && json['images']['jpg'] != null) {
      img = json['images']['jpg']['image_url'] ?? '';
    } else if (json['image_url'] != null) {
      img = json['image_url'];
    }
    return Anime(
      malId: id,
      title: json['title'] ?? json['title_english'] ?? '',
      imageUrl: img,
      score: (json['score'] != null) ? (json['score'] as num).toDouble() : 0.0,
      synopsis: json['synopsis'] ?? '',
    );
  }
}
