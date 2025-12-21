import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  static String get baseUrl =>
      dotenv.env['BASE_URL'] ?? 'http://localhost:5064/api';
  // Endpointler
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String books = '/books';
}
