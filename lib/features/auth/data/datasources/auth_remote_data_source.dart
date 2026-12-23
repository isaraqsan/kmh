import '../../../../core/network/api_exception.dart';
import '../models/auth_session_model.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthSessionModel> login({
    required String username,
    required String password,
  });
}

class AuthRemoteDataSourceDummy implements AuthRemoteDataSource {
  @override
  Future<AuthSessionModel> login({
    required String username,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 800));

    if (username != 'isaraqsan' || password != 'isaraqsan') {
      throw const InvalidCredentialsException();
    }

    return const AuthSessionModel(
      user: UserModel(
        id: 'dummy-user-1',
        username: 'isaraqsan',
        name: 'Isara Qsan',
      ),
      token: 'dummy-token-isaraqsan',
    );
  }
}
