import 'package:book_app/core/app_database.dart';
import 'package:book_app/features/library/application/get_library_use_case.dart';
import 'package:book_app/features/library/application/toggle_read_use_case.dart';
import 'package:book_app/features/library/domain/library_repository.dart';
import 'package:book_app/features/library/infrastructure/library_dao.dart';
import 'package:book_app/features/library/infrastructure/library_repository_impl.dart';
import 'package:book_app/features/home/application/get_books_use_case.dart';
import 'package:book_app/features/home/domain/book_repository.dart';
import 'package:book_app/features/home/infrastructure/book_repository_impl.dart';
import 'package:book_app/features/home/infrastructure/remote/book_api.dart';
import 'package:book_app/features/home/presentation/home_view_model.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());
  getIt.registerLazySingleton<LibraryDao>(
    () => LibraryDao(appDatabase: getIt<AppDatabase>()),
  );

  getIt.registerLazySingleton<LibraryRepository>(
    () => LibraryRepositoryImpl(dao: getIt<LibraryDao>()),
  );

  getIt.registerLazySingleton<GetLibraryUseCase>(
    () => GetLibraryUseCase(repository: getIt<LibraryRepository>()),
  );

  getIt.registerLazySingleton<ToggleReadUseCase>(
    () => ToggleReadUseCase(repository: getIt<LibraryRepository>()),
  );

  getIt.registerLazySingleton<BookApi>(() => BookApi());
  getIt.registerLazySingleton<BookRepository>(
    () => BookRepositoryImpl(api: getIt<BookApi>()),
  );
  getIt.registerLazySingleton<GetBooksUseCase>(
    () => GetBooksUseCase(repository: getIt<BookRepository>()),
  );
  getIt.registerLazySingleton<HomeViewModel>(
    () => HomeViewModel(
      getBooks: getIt<GetBooksUseCase>(),
      getLibrary: getIt<GetLibraryUseCase>(),
      toggleReadBook: getIt<ToggleReadUseCase>(),
    ),
  );
}
