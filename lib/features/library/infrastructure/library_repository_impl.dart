import 'package:book_app/features/home/domain/book.dart';
import 'package:book_app/features/library/domain/library_repository.dart';
import 'package:book_app/features/library/infrastructure/library_dao.dart';

class LibraryRepositoryImpl implements LibraryRepository {
  final LibraryDao dao;

  const new({required this.dao});

  @override
  Future<List<Book>> getBooks() {
    return dao.getBooks();
  }

  @override
  Future<void> addBook(Book book) {
    return dao.addBook(book);
  }

  @override
  Future<void> removeBook(int id) {
    return dao.removeBook(id);
  }
}
