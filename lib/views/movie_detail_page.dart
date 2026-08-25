import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../models/movie.dart';
import '../config/api_config.dart';
import '../services/database_service.dart';

class MovieDetailPage extends StatefulWidget {
  final Movie movie;

  const MovieDetailPage({
    super.key,
    required this.movie,
  });

  @override
  State<MovieDetailPage> createState() =>
      _MovieDetailPageState();
}

class _MovieDetailPageState
    extends State<MovieDetailPage> {

  bool favorite = false;

  @override
  void initState() {
    super.initState();
    checkFavorite();
  }

  Future<void> checkFavorite() async {
    final result =
        await DatabaseService.isFavorite(widget.movie.id);

    setState(() {
      favorite = result;
    });
  }

  Future<void> toggleFavorite() async {
    if (favorite) {
      await DatabaseService.deleteFavorite(
        widget.movie.id,
      );
    } else {
      await DatabaseService.addFavorite(
        widget.movie,
      );
    }

    if (!mounted) return;

    setState(() {
      favorite = !favorite;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          favorite
              ? 'Adicionado aos favoritos ❤️'
              : 'Removido dos favoritos',
        ),
      ),
    );
  }

  Future<void> rateMovie() async {
    double rating = widget.movie.rating;

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Avaliar'),
          content: StatefulBuilder(
            builder: (context, setStateDialog) {
              return Slider(
                value: rating,
                min: 0,
                max: 5,
                divisions: 5,
                label: rating.toString(),
                onChanged: (value) {
                  setStateDialog(() {
                    rating = value;
                  });
                },
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () async {
                await DatabaseService.updateRating(
                  widget.movie.id,
                  rating,
                );

                widget.movie.rating = rating;

                if (context.mounted) {
                  Navigator.of(context).pop();
                }
              },
              child: const Text('SALVAR'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final movie = widget.movie;

    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (movie.posterPath != null)
              CachedNetworkImage(
                imageUrl:
                    '${ApiConfig.imageUrl}${movie.posterPath}',
                height: 400,
                fit: BoxFit.cover,
              ),

            const SizedBox(height: 20),

            Text(
              movie.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              movie.type == 'movie'
                  ? '🎬 Filme'
                  : '📺 Série',
            ),

            const SizedBox(height: 20),

            Text(
              movie.overview.isEmpty
                  ? 'Sem descrição disponível.'
                  : movie.overview,
              textAlign: TextAlign.justify,
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: toggleFavorite,
                icon: Icon(
                  favorite
                      ? Icons.favorite
                      : Icons.favorite_border,
                ),
                label: Text(
                  favorite
                      ? 'REMOVER DOS FAVORITOS'
                      : 'ADICIONAR AOS FAVORITOS',
                ),
              ),
            ),

            const SizedBox(height: 10),

            OutlinedButton.icon(
              onPressed: favorite ? rateMovie : null,
              icon: const Icon(Icons.star),
              label: const Text('AVALIAR'),
            ),
          ],
        ),
      ),
    );
  }
}