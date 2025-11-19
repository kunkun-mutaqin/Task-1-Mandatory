import 'package:get/get.dart';
import 'movie.dart';

class MovieController extends GetxController {
  final RxList<Movie> movies = <Movie>[
    Movie(
      id: 'm1',
      title: 'Avengers Endgame',
      imagePath: 'lib/assets/avenger.jpg',
      genre: 'Action',
      rating: 8.4,
    ),
    Movie(
      id: 'm2',
      title: 'John Wick',
      imagePath: 'lib/assets/johnwick.jpg',
      genre: 'Action',
      rating: 7.9,
    ),
    Movie(
      id: 'm3',
      title: 'Interstellar',
      imagePath: 'lib/assets/interstellar.png',
      genre: 'Sci-Fi',
      rating: 8.6,
    ),
    Movie(
      id: 'm4',
      title: 'Your Name',
      imagePath: 'lib/assets/yourname.png',
      genre: 'Animation',
      rating: 8.4,
    ),
    Movie(
      id: 'm5',
      title: 'Spirited Away',
      imagePath: 'lib/assets/spiritedaway.png',
      genre: 'Animation',
      rating: 8.6,
    ),
      Movie(
      id: 'm6',
      title: 'Transformer',
      imagePath: 'lib/assets/transformer.jpg',
      genre: 'Action',
      rating: 7.5,
    ),
    Movie(
      id: 'm7',
      title: 'Dune',
      imagePath: 'lib/assets/dune.jpg',
      genre: 'Sci-Fi',
      rating: 8.0,
    ),
    Movie(
      id: 'm8',
      title: 'Star Trek',
      imagePath: 'lib/assets/startrek.jpg',
      genre: 'Sci-Fi',
      rating: 7.0,
    ),
    Movie(
      id: 'm9',
      title: 'Chainsaw Man',
      imagePath: 'lib/assets/chainsawman.jpg',
      genre: 'Animation',
      rating: 8.2,
    ),
  ].obs;

  final RxList<String> favorites = <String>[].obs;

  bool isFavorite(String movieId) => favorites.contains(movieId);

  void toggleFavorite(String movieId) {
    if (favorites.contains(movieId)) {
      favorites.remove(movieId);
    } else {
      favorites.add(movieId);
    }
  }

  Movie? getById(String id) => movies.firstWhereOrNull((m) => m.id == id);
}