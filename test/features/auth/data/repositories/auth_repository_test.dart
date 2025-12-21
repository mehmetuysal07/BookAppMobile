import 'package:book_mobile/core/error/failures.dart';
import 'package:book_mobile/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:book_mobile/features/auth/data/models/user_model.dart';
import 'package:book_mobile/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRemoteDataSource extends Mock implements AuthRemoteDataSource {}

class MockFlutterSecureStorage extends Mock implements FlutterSecureStorage {}

void main() {
  late AuthRepositoryImpl authRepository;
  late MockAuthRemoteDataSource mockRemoteDataSource;
  late MockFlutterSecureStorage mockStorage;

  setUp(() {
    mockRemoteDataSource = MockAuthRemoteDataSource();
    mockStorage = MockFlutterSecureStorage();
    authRepository = AuthRepositoryImpl(
      remoteDataSource: mockRemoteDataSource,
      storage: mockStorage,
    );
  });

  group('login', () {
    const tUsername = 'testuser';
    const tPassword = 'password123';
    final tAuthResponse = AuthResponseModel(token: 'test_token');

    test('should return Right(null) when login is successful', () async {
      // arrange
      when(
        () => mockRemoteDataSource.login(any(), any()),
      ).thenAnswer((_) async => tAuthResponse);
      when(
        () => mockStorage.write(
          key: any(named: 'key'),
          value: any(named: 'value'),
        ),
      ).thenAnswer((_) async {});

      // act
      final result = await authRepository.login(tUsername, tPassword);

      // assert
      expect(result, const Right(null));
      verify(() => mockRemoteDataSource.login(tUsername, tPassword));
      verify(
        () => mockStorage.write(key: 'auth_token', value: tAuthResponse.token),
      );
      verify(() => mockStorage.write(key: 'auth_username', value: tUsername));
    });

    test('should return ServerFailure when login fails', () async {
      // arrange
      when(
        () => mockRemoteDataSource.login(any(), any()),
      ).thenThrow(const ServerFailure('Login failed'));

      // act
      final result = await authRepository.login(tUsername, tPassword);

      // assert
      expect(result, const Left(ServerFailure('Login failed')));
      verify(() => mockRemoteDataSource.login(tUsername, tPassword));
      verifyZeroInteractions(mockStorage);
    });
  });
}
