import 'package:book_mobile/features/books/domain/entities/book_entity.dart';
import 'package:book_mobile/features/books/domain/usecases/book_usecases.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:equatable/equatable.dart';

// States
abstract class BookState extends Equatable {
  const BookState();
  @override
  List<Object?> get props => [];
}

class BookInitial extends BookState {}

class BookLoading extends BookState {}

class BookLoaded extends BookState {
  final List<BookEntity> books;
  const BookLoaded(this.books);
  @override
  List<Object> get props => [books];
}

class BookError extends BookState {
  final String message;
  const BookError(this.message);
  @override
  List<Object> get props => [message];
}

class BookOperationSuccess extends BookState {
  final String message;
  const BookOperationSuccess(this.message);
  @override
  List<Object> get props => [message];
}

// Notifier
class BookNotifier extends StateNotifier<BookState> {
  final GetBooksUseCase _getBooksUseCase;
  final AddBookUseCase _addBookUseCase;
  final UpdateBookUseCase _updateBookUseCase;
  final DeleteBookUseCase _deleteBookUseCase;

  BookNotifier({
    required GetBooksUseCase getBooksUseCase,
    required AddBookUseCase addBookUseCase,
    required UpdateBookUseCase updateBookUseCase,
    required DeleteBookUseCase deleteBookUseCase,
  }) : _getBooksUseCase = getBooksUseCase,
       _addBookUseCase = addBookUseCase,
       _updateBookUseCase = updateBookUseCase,
       _deleteBookUseCase = deleteBookUseCase,
       super(BookInitial());

  Future<void> fetchBooks() async {
    state = BookLoading();
    final result = await _getBooksUseCase();
    result.fold(
      (failure) => state = BookError(failure.message),
      (books) => state = BookLoaded(books),
    );
  }

  Future<void> addBook(BookEntity book) async {
    state = BookLoading();
    final result = await _addBookUseCase(book);
    result.fold((failure) => state = BookError(failure.message), (_) {
      state = const BookOperationSuccess('Kitap başarıyla eklendi');
      fetchBooks(); // Refresh list
    });
  }

  Future<void> updateBook(BookEntity book) async {
    state = BookLoading();
    final result = await _updateBookUseCase(book);
    result.fold((failure) => state = BookError(failure.message), (_) {
      state = const BookOperationSuccess('Kitap güncellendi');
      fetchBooks();
    });
  }

  Future<void> deleteBook(int id) async {
    // Optimistic update or loading? Let's use loading for safety
    state = BookLoading();

    final result = await _deleteBookUseCase(id);
    result.fold((failure) => state = BookError(failure.message), (_) {
      state = const BookOperationSuccess('Kitap silindi');
      fetchBooks();
    });
  }
}

final bookProvider = StateNotifierProvider<BookNotifier, BookState>((ref) {
  return BookNotifier(
    getBooksUseCase: ref.watch(getBooksUseCaseProvider),
    addBookUseCase: ref.watch(addBookUseCaseProvider),
    updateBookUseCase: ref.watch(updateBookUseCaseProvider),
    deleteBookUseCase: ref.watch(deleteBookUseCaseProvider),
  );
});
