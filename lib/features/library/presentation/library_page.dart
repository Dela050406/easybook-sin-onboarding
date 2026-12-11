import 'package:book_app/features/home/domain/book.dart';
import 'package:book_app/features/home/presentation/book_card.dart';
import 'package:book_app/features/home/presentation/book_detail_page.dart';
import 'package:book_app/features/home/presentation/home_view_model.dart';
import 'package:flutter/material.dart';

class LibraryPage extends StatelessWidget {
  const new({super.key, required this.viewModel});
  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        if (viewModel.library.isEmpty) {
          return Center(child: Text('Your library is empty'));
        }

        return ListView.builder(
          itemCount: viewModel.library.length,
          itemBuilder: (context, index) {
            Book book = viewModel.library[index];
            return GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      BookDetailPage(book: book, viewModel: viewModel),
                ),
              ),
              child: BookCard(
                book: book,
                onDelete: () => viewModel.toggleRead(book),
              ),
            );
          },
        );
      },
    );
  }
}
