import 'package:book_mobile/core/error/failures.dart';
import 'package:book_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepository {
  Future<Either<Failure, void>> login(String username, String password);
  Future<Either<Failure, void>> register(String username, String password);
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, UserEntity?>> getCurrentUser();
  Future<bool> isAuthenticated();
}
