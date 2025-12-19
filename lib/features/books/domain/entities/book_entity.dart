import 'package:equatable/equatable.dart';

class BookEntity extends Equatable {
  final int id;
  final String title;
  final String author;
  final String genre;
  final String? createdAt;

  const BookEntity({
    required this.id,
    required this.title,
    required this.author,
    required this.genre,
    this.createdAt,
  });

  @override
  List<Object?> get props => [id, title, author, genre, createdAt];
}
