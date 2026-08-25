import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../models/movie.dart';
import '../config/api_config.dart';
import '../services/database_service.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() =>
      _FavoritesPageState();
}

class _FavoritesPageState
    extends State<FavoritesPage> {

  List<Movie> favorites = [];

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    final data =
        await DatabaseService.getFavorites();

    setState(() {
      favorites = data;
    });
  }

  Future<void> deleteMovie(int id) async {
    await DatabaseService.deleteFavorite(id);

    await loadFavorites();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Filme removido dos favoritos!',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (favorites.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite_border,
              size: 80,
            ),
            SizedBox(height: 15),
            Text(
              'Nenhum favorito ainda',
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: loadFavorites,
      child: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: favorites.length,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.62,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          final movie = favorites[index];

          return Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                Expanded(
                  child: movie.posterPath != null
                      ? CachedNetworkImage(
                          imageUrl:
                              '${ApiConfig.imageUrl}${movie.posterPath}',
                          width: double.infinity,
                          fit: BoxFit.cover,
                        )
                      : const Icon(
                          Icons.movie,
                          size: 60,
                        ),
                ),

                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    movie.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                ),

                Text(
                  movie.type == 'movie'
                      ? '🎬 Filme'
                      : '📺 Série',
                ),

                if (movie.rating > 0)
                  Text(
                    '⭐ ${movie.rating}',
                  ),

                IconButton(
                  onPressed: () {
                    deleteMovie(movie.id);
                  },
                  icon: const Icon(
                    Icons.delete,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}