import 'package:book_mobile/core/error/failures.dart';
import 'package:book_mobile/features/books/data/repositories/book_repository_impl.dart';
import 'package:book_mobile/features/books/domain/entities/book_entity.dart';
import 'package:book_mobile/features/books/domain/repositories/book_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GetBooksUseCase {
  final BookRepository repository;
  GetBooksUseCase(this.repository);
  Future<Either<Failure, List<BookEntity>>> call() async =>
      repository.getBooks();
}

class AddBookUseCase {
  final BookRepository repository;
  AddBookUseCase(this.repository);
  Future<Either<Failure, void>> call(BookEntity book) async =>
      repository.addBook(book);
}

class UpdateBookUseCase {
  final BookRepository repository;
  UpdateBookUseCase(this.repository);
  Future<Either<Failure, void>> call(BookEntity book) async =>
      repository.updateBook(book);
}

class DeleteBookUseCase {
  final BookRepository repository;
  DeleteBookUseCase(this.repository);
  Future<Either<Failure, void>> call(int id) async => repository.deleteBook(id);
}

// Providers
final getBooksUseCaseProvider = Provider<GetBooksUseCase>((ref) {
  return GetBooksUseCase(ref.watch(bookRepositoryProvider));
});

final addBookUseCaseProvider = Provider<AddBookUseCase>((ref) {
  return AddBookUseCase(ref.watch(bookRepositoryProvider));
});

final updateBookUseCaseProvider = Provider<UpdateBookUseCase>((ref) {
  return UpdateBookUseCase(ref.watch(bookRepositoryProvider));
});

final deleteBookUseCaseProvider = Provider<DeleteBookUseCase>((ref) {
  return DeleteBookUseCase(ref.watch(bookRepositoryProvider));
});
