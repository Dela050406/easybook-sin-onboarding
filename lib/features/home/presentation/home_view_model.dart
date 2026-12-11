import 'package:book_app/features/home/application/get_books_use_case.dart';
import 'package:book_app/features/home/domain/book.dart';
import 'package:book_app/features/library/application/get_library_use_case.dart';
import 'package:book_app/features/library/application/toggle_read_use_case.dart';
import 'package:flutter/material.dart';

class HomeViewModel extends ChangeNotifier {
  final GetBooksUseCase getBooks;
  final GetLibraryUseCase getLibrary;
  final ToggleReadUseCase toggleReadBook;

  new({
    required this.getBooks,
    required this.getLibrary,
    required this.toggleReadBook,
  }) {
    loadBooks();
  }

  List<Book> books = [];
  List<Book> library = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> loadBooks() async {
    isLoading = true;
    notifyListeners();

    // The library is local, so it loads even without internet
    library = await getLibrary.execute();

    try {
      books = await getBooks.execute();
      errorMessage = null;
    } catch (e) {
      errorMessage = 'Could not load the books';
    }

    isLoading = false;
    notifyListeners();
  }

  /// Returns the saved book, or null if it has not been read
  Book? findInLibrary(int id) {
    return library.where((book) => book.id == id).firstOrNull;
  }

  Future<void> toggleRead(Book book) async {
    await toggleReadBook.execute(book);
    library = await getLibrary.execute();
    notifyListeners();
  }
}
