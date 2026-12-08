import '../repositories/auth_repository.dart';

class CheckAuthUseCase {
  const CheckAuthUseCase(this._repository);

  final AuthRepository _repository;

  Future<bool> call() => _repository.isAuthenticated();
}
