import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'movie.dart';
import 'movie_controller.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;
  final double width;

  const MovieCard({Key? key, required this.movie, this.width = 150})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final MovieController c = Get.find();

    return Container(
      width: width,
      height: 260, // tinggi total card
      margin: const EdgeInsets.only(left: 12),
      child: Card(
        color: const Color(0xFF1E1E1E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 3,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ------------------------------
            // BAGIAN GAMBAR + TOMBOL FAVORIT
            // ------------------------------
            Stack(
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.asset(
                    movie.imagePath,
                    width: width,
                    height: 180, // gambar panjang
                    fit: BoxFit.cover,
                  ),
                ),

                // Ikon favorit
                Positioned(
                  right: 8,
                  top: 8,
                  child: Obx(() {
                    final isFav = c.isFavorite(movie.id);
                    return GestureDetector(
                      onTap: () => c.toggleFavorite(movie.id),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: Colors.black45,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          color: isFav ? Colors.redAccent : Colors.white,
                          size: 18,
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // ------------------------------
            // JUDUL FILM
            // ------------------------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6.0),
              child: Text(
                movie.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 13, // judul sedikit lebih kecil
                ),
              ),
            ),

            const SizedBox(height: 6),

            // ------------------------------
            // RATING
            // ------------------------------
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 6.0, vertical: 4),
              child: Row(
                children: [
                  const Icon(Icons.star, size: 14, color: Colors.amber),
                  const SizedBox(width: 4),
                  Text(
                    movie.rating.toString(),
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
