import '../entities/login_session.dart';
import '../entities/union_location.dart';

abstract class AuthRepository {
  Future<List<UnionLocation>> getLocations();

  Future<void> selectLocation(UnionLocation location);

  Future<bool> shouldShowForgotPassword();

  Future<bool> isForceUpdateRequired(String versionCode);

  Future<LoginSession> login({
    required String userId,
    required String password,
  });

  Future<void> logout();

  Future<bool> isAuthenticated();

  PostLoginDestination destinationFor(String userAppType);
}
