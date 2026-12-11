import 'package:book_app/features/home/domain/book.dart';

abstract class LibraryRepository {
  Future<List<Book>> getBooks();
  Future<void> addBook(Book book);
  Future<void> removeBook(int id);
}
