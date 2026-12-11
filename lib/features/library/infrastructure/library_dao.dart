import 'package:book_app/core/app_database.dart';
import 'package:book_app/features/home/domain/book.dart';
import 'package:sqflite/sqflite.dart';

class LibraryDao {
  final AppDatabase appDatabase;

  const new({required this.appDatabase});

  Future<List<Book>> getBooks() async {
    final Database database = await appDatabase.database;
    final maps = await database.query('library');

    return maps
        .map(
          (map) => Book(
            id: map['id'] as int,
            title: map['title'] as String,
            author: map['author'] as String,
            cover: map['cover'] as String,
            publisher: map['publisher'] as String,
            year: map['year'] as int,
            rating: map['rating'] as double,
            genre: map['genre'] as String,
            overview: map['overview'] as String,
            readAt: map['read_at'] as String,
          ),
        )
        .toList();
  }

  Future<void> addBook(Book book) async {
    final Database database = await appDatabase.database;
    await database.insert('library', {
      'id': book.id,
      'title': book.title,
      'author': book.author,
      'cover': book.cover,
      'publisher': book.publisher,
      'year': book.year,
      'rating': book.rating,
      'genre': book.genre,
      'overview': book.overview,
      'read_at': DateTime.now().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> removeBook(int id) async {
    final Database database = await appDatabase.database;
    await database.delete('library', where: 'id = ?', whereArgs: [id]);
  }
}
