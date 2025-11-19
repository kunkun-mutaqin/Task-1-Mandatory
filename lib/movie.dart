class Movie {
  final String id;
  final String title;
  final String imagePath; // local asset path
  final String genre;
  final double rating;

  Movie({
    required this.id,
    required this.title,
    required this.imagePath,
    required this.genre,
    required this.rating,
  });
}