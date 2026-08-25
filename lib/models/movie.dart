class Movie {
  final int id;
  final String title;
  final String? posterPath;
  final String type;
  final String overview;
  final String? releaseDate;

  double rating;

  Movie({
    required this.id,
    required this.title,
    this.posterPath,
    required this.type,
    this.overview = '',
    this.releaseDate,
    this.rating = 0,
  });

  // TMDB -> Movie
  factory Movie.fromJson(
    Map<String, dynamic> json,
    String type,
  ) {
    return Movie(
      id: json['id'],
      title: json['title'] ??
          json['name'] ??
          'Sem título',
      posterPath: json['poster_path'],
      type: type,
      overview: json['overview'] ?? '',
      releaseDate:
          json['release_date'] ??
          json['first_air_date'],
    );
  }

  // SQLite -> Movie
  factory Movie.fromMap(
    Map<String, dynamic> map,
  ) {
    return Movie(
      id: map['id'],
      title: map['title'],
      posterPath: map['posterPath'],
      type: map['type'] ?? 'movie',
      overview: map['overview'] ?? '',
      releaseDate: map['releaseDate'],
      rating: map['rating'] == null
          ? 0
          : (map['rating'] as num).toDouble(),
    );
  }

  // Movie -> SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'posterPath': posterPath,
      'type': type,
      'overview': overview,
      'releaseDate': releaseDate,
      'rating': rating,
    };
  }
}