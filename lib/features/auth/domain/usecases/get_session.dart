import '../../../../core/usecase/usecase.dart';
import '../entities/auth_session.dart';
import '../repositories/auth_repository.dart';

class GetSession extends UseCase<AuthSession?, NoParams> {
  final AuthRepository repository;

  GetSession(this.repository);

  @override
  Future<AuthSession?> call(NoParams params) {
    return repository.getSession();
  }
}
