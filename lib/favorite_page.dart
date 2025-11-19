import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'movie_controller.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final MovieController c = Get.find();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        backgroundColor: const Color(0xFF0F0F0F),
        actions: [
          Obx(() {
            return IconButton(
              icon: const Icon(Icons.clear_all),
              onPressed: c.favorites.isEmpty ? null : () => c.favorites.clear(),
            );
          })
        ],
      ),
      body: Obx(() {
        if (c.favorites.isEmpty) {
          return const Center(
            child: Text('Belum ada film favorit', style: TextStyle(color: Colors.white70)),
          );
        }

        // show favorite movies as list
        return ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: c.favorites.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final movieId = c.favorites[index];
            final movie = c.getById(movieId);
            if (movie == null) return const SizedBox.shrink();

            return Dismissible(
              key: ValueKey(movie.id),
              direction: DismissDirection.endToStart,
              onDismissed: (_) => c.favorites.remove(movie.id),
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                color: Colors.red,
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              child: ListTile(
                tileColor: const Color(0xFF1A1A1A),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Image.asset(movie.imagePath, width: 56, height: 80, fit: BoxFit.cover),
                ),
                title: Text(movie.title, style: const TextStyle(color: Colors.white)),
                subtitle: Text(movie.genre, style: const TextStyle(color: Colors.white70)),
                trailing: IconButton(
                  icon: const Icon(Icons.favorite, color: Colors.redAccent),
                  onPressed: () => c.toggleFavorite(movie.id),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}