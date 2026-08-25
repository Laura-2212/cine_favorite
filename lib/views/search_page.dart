import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../models/movie.dart';
import '../services/tmdb_service.dart';
import '../config/api_config.dart';
import 'movie_detail_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final controller = TextEditingController();

  List<Movie> results = [];

  bool loading = false;

  Future<void> search() async {
    if (controller.text.trim().isEmpty) {
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      final movies = await TmdbService.searchAll(
        controller.text.trim(),
      );

      if (!mounted) return;

      setState(() {
        results = movies;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          TextField(
            controller: controller,
            onSubmitted: (_) => search(),
            decoration: InputDecoration(
              hintText: 'Buscar filmes ou séries...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                onPressed: search,
                icon: const Icon(Icons.send),
              ),
              border: const OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 15),

          if (loading)
            const Expanded(
              child: Center(
                child: CircularProgressIndicator(),
              ),
            )
          else
            Expanded(
              child: GridView.builder(
                itemCount: results.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.62,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  final movie = results[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              MovieDetailPage(movie: movie),
                        ),
                      );
                    },
                    child: Card(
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

                          const SizedBox(height: 8),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}