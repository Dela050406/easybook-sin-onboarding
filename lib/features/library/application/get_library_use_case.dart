import 'package:book_app/features/home/domain/book.dart';
import 'package:book_app/features/library/domain/library_repository.dart';

class GetLibraryUseCase {
  final LibraryRepository repository;

  const new({required this.repository});

  Future<List<Book>> execute() {
    return repository.getBooks();
  }
}
