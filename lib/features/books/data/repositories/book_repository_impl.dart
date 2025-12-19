import 'package:book_mobile/core/error/failures.dart';
import 'package:book_mobile/features/books/data/datasources/book_remote_data_source.dart';
import 'package:book_mobile/features/books/data/models/book_model.dart';
import 'package:book_mobile/features/books/domain/entities/book_entity.dart';
import 'package:book_mobile/features/books/domain/repositories/book_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BookRepositoryImpl implements BookRepository {
  final BookRemoteDataSource remoteDataSource;

  BookRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<BookEntity>>> getBooks() async {
    try {
      final result = await remoteDataSource.getBooks();
      return Right(result);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, BookEntity>> getBookById(int id) async {
    try {
      final result = await remoteDataSource.getBookById(id);
      return Right(result);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> addBook(BookEntity book) async {
    try {
      await remoteDataSource.addBook(BookModel.fromEntity(book));
      return const Right(null);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateBook(BookEntity book) async {
    try {
      await remoteDataSource.updateBook(BookModel.fromEntity(book));
      return const Right(null);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteBook(int id) async {
    try {
      await remoteDataSource.deleteBook(id);
      return const Right(null);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}

final bookRepositoryProvider = Provider<BookRepository>((ref) {
  return BookRepositoryImpl(
    remoteDataSource: ref.watch(bookRemoteDataSourceProvider),
  );
});
