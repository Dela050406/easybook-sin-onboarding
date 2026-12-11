import 'package:book_app/features/home/domain/book.dart';
import 'package:book_app/features/home/presentation/home_view_model.dart';
import 'package:flutter/material.dart';

class BookDetailPage extends StatelessWidget {
  const new({super.key, required this.book, required this.viewModel});
  final Book book;
  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            expandedHeight: MediaQuery.of(context).size.height * 0.40,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: book.id,
                child: Image.network(
                  book.cover,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              Text(book.title, style: Theme.of(context).textTheme.headlineSmall),
              Text('Author: ${book.author}'),
              Text('Publisher: ${book.publisher}'),
              Text('Year: ${book.year}'),
              Text('Genre: ${book.genre}'),
              Text('Rating: ${book.rating}'),
              Text(book.overview),
              ListenableBuilder(
                listenable: viewModel,
                builder: (context, child) {
                  final Book? saved = viewModel.findInLibrary(book.id);

                  return Column(
                    spacing: 8,
                    children: [
                      FilledButton.icon(
                        onPressed: () => viewModel.toggleRead(book),
                        icon: Icon(
                          saved != null
                              ? Icons.check_circle
                              : Icons.circle_outlined,
                        ),
                        label: Text(
                          saved != null ? 'Read (unmark)' : 'Mark as read',
                        ),
                      ),
                      if (saved != null)
                        Text('Read on ${saved.readAt!.split('T').first}'),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
