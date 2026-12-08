import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/union_locations_cache.dart';
import '../../domain/entities/login_session.dart';
import '../../domain/entities/union_location.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/check_auth_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSourceImpl(
    client: ref.watch(dioClientProvider),
    deviceIdentityService: ref.watch(deviceIdentityServiceProvider),
  );
});

final unionLocationsCacheProvider = Provider<UnionLocationsCache>((ref) {
  return UnionLocationsCache(ref.watch(jsonCacheStoreProvider));
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    remoteDataSource: ref.watch(authRemoteDataSourceProvider),
    prefs: ref.watch(prefsServiceProvider),
    dioClient: ref.watch(dioClientProvider),
    sessionManager: ref.watch(sessionManagerProvider),
    unionCache: ref.watch(unionLocationsCacheProvider),
  );
});

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  return LoginUseCase(ref.watch(authRepositoryProvider));
});

final logoutUseCaseProvider = Provider<LogoutUseCase>((ref) {
  return LogoutUseCase(ref.watch(authRepositoryProvider));
});

final checkAuthUseCaseProvider = Provider<CheckAuthUseCase>((ref) {
  return CheckAuthUseCase(ref.watch(authRepositoryProvider));
});

final locationsProvider = FutureProvider.autoDispose<List<UnionLocation>>((
  ref,
) async {
  return ref.watch(authRepositoryProvider).getLocations();
});

class LoginUiState {
  const LoginUiState({
    this.selectedLocation,
    this.showForgotPassword = false,
    this.forceUpdate = false,
    this.isSubmitting = false,
    this.errorMessage,
    this.session,
    this.destination,
  });

  final UnionLocation? selectedLocation;
  final bool showForgotPassword;
  final bool forceUpdate;
  final bool isSubmitting;
  final String? errorMessage;
  final LoginSession? session;
  final PostLoginDestination? destination;

  LoginUiState copyWith({
    UnionLocation? selectedLocation,
    bool? showForgotPassword,
    bool? forceUpdate,
    bool? isSubmitting,
    String? errorMessage,
    LoginSession? session,
    PostLoginDestination? destination,
    bool clearError = false,
    bool clearSession = false,
  }) {
    return LoginUiState(
      selectedLocation: selectedLocation ?? this.selectedLocation,
      showForgotPassword: showForgotPassword ?? this.showForgotPassword,
      forceUpdate: forceUpdate ?? this.forceUpdate,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      session: clearSession ? null : (session ?? this.session),
      destination: destination ?? this.destination,
    );
  }
}

final loginControllerProvider =
    StateNotifierProvider<LoginController, LoginUiState>((ref) {
      return LoginController(ref);
    });

class LoginController extends StateNotifier<LoginUiState> {
  LoginController(this._ref) : super(const LoginUiState());

  final Ref _ref;

  AuthRepository get _repo => _ref.read(authRepositoryProvider);

  Future<void> onLocationSelected(UnionLocation location) async {
    state = state.copyWith(
      selectedLocation: location,
      showForgotPassword: false,
      clearError: true,
    );
    try {
      await _repo.selectLocation(location);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(errorMessage: failure.message);
      return;
    }

    var needsUpdate = false;
    var showForgot = false;
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      needsUpdate = await _repo.isForceUpdateRequired(packageInfo.buildNumber);
    } catch (_) {}
    try {
      showForgot = await _repo.shouldShowForgotPassword();
    } catch (_) {}

    state = state.copyWith(
      forceUpdate: needsUpdate,
      showForgotPassword: showForgot,
    );
  }

  Future<void> login({required String userId, required String password}) async {
    if (state.selectedLocation == null) {
      state = state.copyWith(errorMessage: 'Please select union');
      return;
    }
    if (userId.trim().isEmpty) {
      state = state.copyWith(errorMessage: 'Please enter user ID');
      return;
    }
    if (password.isEmpty) {
      state = state.copyWith(errorMessage: 'Please enter password');
      return;
    }

    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final session = await _ref.read(loginUseCaseProvider)(
        userId: userId.trim(),
        password: password,
      );
      final destination = _repo.destinationFor(session.userAppType);
      if (destination == PostLoginDestination.unsupported) {
        await _repo.logout();
        state = state.copyWith(
          isSubmitting: false,
          errorMessage: 'Unauthorized user type',
          clearSession: true,
        );
        return;
      }
      state = state.copyWith(
        isSubmitting: false,
        session: session,
        destination: destination,
      );
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: failure.message,
      );
    }
  }

  Future<void> logout() async {
    await _ref.read(logoutUseCaseProvider)();
    state = const LoginUiState();
  }
}

final sessionSummaryProvider = Provider<Map<String, String>>((ref) {
  final prefs = ref.watch(prefsServiceProvider);
  return {
    'name': prefs.currentUserName,
    'code': prefs.currentUserCode,
    'mcc': prefs.mccName,
    'type': prefs.userAppType,
  };
});

/// Used by splash to decide next route (same as native SplashActivity).
final splashDestinationProvider = FutureProvider<String>((ref) async {
  await Future<void>.delayed(AppConstants.splashDuration);
  final prefs = ref.read(prefsServiceProvider);
  // Native SplashActivity → WelcomeScreenActivity when not logged in.
  if (!prefs.isLoggedIn) return 'welcome';

  final type = prefs.userAppType;
  return switch (postLoginDestinationFor(type)) {
    PostLoginDestination.dashboard => 'home',
    PostLoginDestination.rpList => 'rpVlcList',
    PostLoginDestination.zoneReport => 'zoneReport',
    PostLoginDestination.unsupported => 'welcome',
  };
});
