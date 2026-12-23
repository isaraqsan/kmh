import '../../../../core/usecase/usecase.dart';
import '../entities/auth_session.dart';
import '../repositories/auth_repository.dart';

class LoginParams {
  final String username;
  final String password;

  const LoginParams({
    required this.username,
    required this.password,
  });
}

class Login extends UseCase<AuthSession, LoginParams> {
  final AuthRepository repository;

  Login(this.repository);

  @override
  Future<AuthSession> call(LoginParams params) {
    return repository.login(
      username: params.username,
      password: params.password,
    );
  }
}
