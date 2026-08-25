import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/movie.dart';

class DatabaseService {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();

    return _database!;
  }

  static Future<Database> _initDatabase() async {
    final path = join(
      await getDatabasesPath(),
      'cinefavorite.db',
    );

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE favorites (
            id INTEGER PRIMARY KEY,
            title TEXT NOT NULL,
            posterPath TEXT,
            type TEXT NOT NULL,
            overview TEXT,
            releaseDate TEXT,
            rating REAL DEFAULT 0
          )
        ''');
      },
    );
  }

  static Future<void> addFavorite(Movie movie) async {
    final db = await database;

    await db.insert(
      'favorites',
      movie.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<List<Movie>> getFavorites() async {
    final db = await database;

    final result = await db.query(
      'favorites',
      orderBy: 'title ASC',
    );

    return result.map((map) {
      return Movie.fromMap(map);
    }).toList();
  }

  static Future<void> deleteFavorite(int id) async {
    final db = await database;

    await db.delete(
      'favorites',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<void> updateRating(
    int id,
    double rating,
  ) async {
    final db = await database;

    await db.update(
      'favorites',
      {'rating': rating},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<bool> isFavorite(int id) async {
    final db = await database;

    final result = await db.query(
      'favorites',
      where: 'id = ?',
      whereArgs: [id],
    );

    return result.isNotEmpty;
  }
}