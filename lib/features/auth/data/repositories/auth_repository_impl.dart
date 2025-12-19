import 'package:book_mobile/core/error/failures.dart';
import 'package:book_mobile/core/network/network_provider.dart';
import 'package:book_mobile/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:book_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:book_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final FlutterSecureStorage storage;

  AuthRepositoryImpl({required this.remoteDataSource, required this.storage});

  @override
  Future<Either<Failure, void>> login(String username, String password) async {
    try {
      final response = await remoteDataSource.login(username, password);
      await storage.write(key: 'auth_token', value: response.token);
      await storage.write(key: 'auth_username', value: username);
      return const Right(null);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> register(
    String username,
    String password,
  ) async {
    try {
      final response = await remoteDataSource.register(username, password);
      await storage.write(key: 'auth_token', value: response.token);
      await storage.write(key: 'auth_username', value: username);
      return const Right(null);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await storage.delete(key: 'auth_token');
      await storage.delete(key: 'auth_username');
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity?>> getCurrentUser() async {
    final token = await storage.read(key: 'auth_token');
    final username = await storage.read(key: 'auth_username');
    if (token != null && username != null) {
      return Right(
        UserEntity(id: '1', username: username, email: 'placeholder'),
      );
    }
    return const Right(null);
  }

  @override
  Future<bool> isAuthenticated() async {
    final token = await storage.read(key: 'auth_token');
    return token != null;
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    remoteDataSource: ref.watch(authRemoteDataSourceProvider),
    storage: ref.watch(secureStorageProvider),
  );
});
