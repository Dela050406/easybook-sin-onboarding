import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  Future<Database>? _database;
  Future<Database> get database => _database ??= _openDatabase();

  Future<Database> _openDatabase() async {
    final path = join(await getDatabasesPath(), 'books.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          create table library (
            id integer primary key,
            title text,
            author text,
            cover text,
            publisher text,
            year integer,
            rating real,
            genre text,
            overview text,
            read_at text
          )
        ''');
      },
    );
  }
}
