import 'package:book_mobile/core/constants/api_constants.dart';
import 'package:book_mobile/core/error/failures.dart';
import 'package:book_mobile/core/network/network_provider.dart';
import 'package:book_mobile/features/books/data/models/book_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract class BookRemoteDataSource {
  Future<List<BookModel>> getBooks();
  Future<BookModel> getBookById(int id);
  Future<void> addBook(BookModel book);
  Future<void> updateBook(BookModel book);
  Future<void> deleteBook(int id);
}

class BookRemoteDataSourceImpl implements BookRemoteDataSource {
  final Dio dio;

  BookRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<BookModel>> getBooks() async {
    try {
      final response = await dio.get(ApiConstants.books);
      return (response.data as List).map((e) => BookModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw ServerFailure(
        e.response?.data['message'] ?? 'Failed to load books',
      );
    }
  }

  @override
  Future<BookModel> getBookById(int id) async {
    try {
      final response = await dio.get('${ApiConstants.books}/$id');
      return BookModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerFailure(e.response?.data['message'] ?? 'Failed to get book');
    }
  }

  @override
  Future<void> addBook(BookModel book) async {
    try {
      await dio.post(ApiConstants.books, data: book.toJson());
    } on DioException catch (e) {
      throw ServerFailure(e.response?.data['message'] ?? 'Failed to add book');
    }
  }

  @override
  Future<void> updateBook(BookModel book) async {
    try {
      await dio.put('${ApiConstants.books}/${book.id}', data: book.toJson());
    } on DioException catch (e) {
      throw ServerFailure(
        e.response?.data['message'] ?? 'Failed to update book',
      );
    }
  }

  @override
  Future<void> deleteBook(int id) async {
    try {
      await dio.delete('${ApiConstants.books}/$id');
    } on DioException catch (e) {
      throw ServerFailure(
        e.response?.data['message'] ?? 'Failed to delete book',
      );
    }
  }
}

final bookRemoteDataSourceProvider = Provider<BookRemoteDataSource>((ref) {
  return BookRemoteDataSourceImpl(dio: ref.watch(dioProvider));
});
