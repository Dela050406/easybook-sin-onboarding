import 'package:book_app/features/home/domain/book.dart';
import 'package:book_app/features/library/domain/library_repository.dart';

class ToggleReadUseCase {
  final LibraryRepository repository;

  const new({required this.repository});

  Future<void> execute(Book book) async {
    final List<Book> books = await repository.getBooks();
    books.any((item) => item.id == book.id)
        ? await repository.removeBook(book.id)
        : await repository.addBook(book);
  }
}
