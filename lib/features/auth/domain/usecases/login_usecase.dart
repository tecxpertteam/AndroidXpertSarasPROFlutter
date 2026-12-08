import '../entities/login_session.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  const LoginUseCase(this._repository);

  final AuthRepository _repository;

  Future<LoginSession> call({
    required String userId,
    required String password,
  }) {
    return _repository.login(userId: userId, password: password);
  }
}
