import 'package:book_app/features/home/domain/book.dart';
import 'package:flutter/material.dart';

class BookCard extends StatelessWidget {
  const new({super.key, required this.book, this.onDelete});
  final Book book;

  /// Only the library sends it, to show the delete button
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Hero(
                tag: book.id,
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: Image.network(
                    book.cover,
                    width: double.infinity,
                    height: 240,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              if (onDelete != null)
                Align(
                  alignment: AlignmentGeometry.topEnd,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: IconButton.filledTonal(
                      onPressed: onDelete,
                      icon: Icon(Icons.delete),
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(book.title, style: TextStyle(fontWeight: FontWeight.bold)),
                Text(book.author),
                Text('${book.year}'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
