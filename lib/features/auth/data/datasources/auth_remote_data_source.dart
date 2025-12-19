import 'package:book_mobile/core/constants/api_constants.dart';
import 'package:book_mobile/core/error/failures.dart';
import 'package:book_mobile/core/network/network_provider.dart';
import 'package:book_mobile/features/auth/data/models/user_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> login(String username, String password);
  Future<AuthResponseModel> register(String username, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<AuthResponseModel> login(String username, String password) async {
    try {
      final response = await dio.post(
        ApiConstants.login,
        data: {'username': username, 'password': password},
      );
      return AuthResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerFailure(e.response?.data['message'] ?? 'Login failed');
    }
  }

  @override
  Future<AuthResponseModel> register(String username, String password) async {
    try {
      final response = await dio.post(
        ApiConstants.register,
        data: {'username': username, 'password': password},
      );
      // Backend'in register sonrası token dönüp dönmediğine göre burası değişebilir.
      // Eger register sadece "ok" dönüyorsa login olunmalı.
      // Varsayım: Register sonrası token dönüyor.
      return AuthResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerFailure(e.response?.data['message'] ?? 'Register failed');
    }
  }
}

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSourceImpl(dio: ref.watch(dioProvider));
});
