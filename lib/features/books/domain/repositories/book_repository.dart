import 'package:book_mobile/core/error/failures.dart';
import 'package:book_mobile/features/books/domain/entities/book_entity.dart';
import 'package:dartz/dartz.dart';

abstract class BookRepository {
  Future<Either<Failure, List<BookEntity>>> getBooks();
  Future<Either<Failure, BookEntity>> getBookById(int id);
  Future<Either<Failure, void>> addBook(BookEntity book);
  Future<Either<Failure, void>> updateBook(BookEntity book);
  Future<Either<Failure, void>> deleteBook(int id);
}
