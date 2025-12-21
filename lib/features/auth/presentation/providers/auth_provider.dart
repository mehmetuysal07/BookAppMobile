import 'package:book_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:book_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:book_mobile/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:book_mobile/features/auth/domain/usecases/auth_usecases.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:equatable/equatable.dart';

// States
abstract class AuthState extends Equatable {
  const AuthState();
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthAuthenticated extends AuthState {}

class AuthUnauthenticated extends AuthState {}

class AuthError extends AuthState {
  final String message;
  const AuthError(this.message);
  @override
  List<Object?> get props => [message];
}

// Notifier
class AuthNotifier extends StateNotifier<AuthState> {
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final AuthRepository _authRepository;
  final Ref _ref;

  AuthNotifier({
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required AuthRepository authRepository,
    required Ref ref,
  }) : _loginUseCase = loginUseCase,
       _registerUseCase = registerUseCase,
       _authRepository = authRepository,
       _ref = ref,
       super(AuthInitial());

  Future<void> login(String username, String password) async {
    state = AuthLoading();
    final result = await _loginUseCase(username, password);
    result.fold((failure) => state = AuthError(failure.message), (_) {
      state = AuthAuthenticated();
      _ref.invalidate(currentUserProvider);
    });
  }

  Future<void> register(String username, String password) async {
    state = AuthLoading();
    final result = await _registerUseCase(username, password);
    result.fold((failure) => state = AuthError(failure.message), (_) {
      state = AuthAuthenticated();
      _ref.invalidate(currentUserProvider);
    });
  }

  Future<void> logout() async {
    state = AuthLoading();
    final result = await _authRepository.logout();
    result.fold((failure) => state = AuthError(failure.message), (_) {
      state = AuthUnauthenticated();
      _ref.invalidate(currentUserProvider);
    });
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    loginUseCase: ref.watch(loginUseCaseProvider),
    registerUseCase: ref.watch(registerUseCaseProvider),
    authRepository: ref.watch(authRepositoryProvider),
    ref: ref,
  );
});

final currentUserProvider = FutureProvider<UserEntity?>((ref) async {
  final getUser = ref.watch(getUserUseCaseProvider);
  final result = await getUser();
  return result.fold((failure) => null, (user) => user);
});
