import '../../../../core/error/failures.dart';
import '../../../../core/network/api_exception.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_data_source.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<AuthSession> login({
    required String username,
    required String password,
  }) async {
    try {
      final sessionModel = await remoteDataSource.login(
        username: username,
        password: password,
      );
      await localDataSource.saveSession(
        token: sessionModel.token,
        username: sessionModel.user.username,
      );
      return sessionModel.toEntity();
    } on InvalidCredentialsException catch (error) {
      throw ServerFailure(
        message: error.message,
        statusCode: error.statusCode,
      );
    } on CacheException catch (error) {
      throw CacheFailure(message: error.message);
    } catch (_) {
      throw const UnknownFailure();
    }
  }

  @override
  Future<void> logout() async {
    try {
      await localDataSource.clearSession();
    } on CacheException catch (error) {
      throw CacheFailure(message: error.message);
    } catch (_) {
      throw const UnknownFailure();
    }
  }

  @override
  Future<AuthSession?> getSession() async {
    try {
      final token = await localDataSource.readToken();
      final username = await localDataSource.readUsername();
      if (token == null || username == null) return null;

      return AuthSession(
        user: User(
          id: 'dummy-user-1',
          username: username,
          name: 'Isara Qsan',
        ),
        token: token,
      );
    } on CacheException catch (error) {
      throw CacheFailure(message: error.message);
    } catch (_) {
      throw const UnknownFailure();
    }
  }
}
