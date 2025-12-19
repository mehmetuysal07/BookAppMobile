import 'package:book_mobile/features/auth/presentation/pages/login_screen.dart';
import 'package:book_mobile/features/auth/presentation/pages/register_screen.dart';
import 'package:book_mobile/features/books/domain/entities/book_entity.dart';
import 'package:book_mobile/features/books/presentation/pages/add_edit_book_screen.dart';
import 'package:book_mobile/features/books/presentation/pages/book_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: CircularProgressIndicator()));
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/login', // Start with login for now
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const BookListScreen(),
      ),
      GoRoute(
        path: '/book/add',
        builder: (context, state) => const AddEditBookScreen(),
      ),
      GoRoute(
        path: '/book/edit',
        builder: (context, state) {
          final book = state.extra as BookEntity;
          return AddEditBookScreen(book: book);
        },
      ),
    ],
  );
});
