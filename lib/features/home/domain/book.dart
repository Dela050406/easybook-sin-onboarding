class Book {
  final int id;
  final String title;
  final String author;
  final String cover;
  final String publisher;
  final int year;
  final double rating;
  final String genre;
  final String overview;

  /// Date when the book was marked as read (null if it is not in the library)
  final String? readAt;

  const new({
    required this.id,
    required this.title,
    required this.author,
    required this.cover,
    required this.publisher,
    required this.year,
    required this.rating,
    required this.genre,
    required this.overview,
    this.readAt,
  });
}
