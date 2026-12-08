import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../data/datasources/farmer_profile_remote_datasource.dart';
import '../../data/models/farmer_profile_models.dart';
import '../../data/repositories/farmer_profile_repository_impl.dart';
import '../../domain/repositories/farmer_profile_repository.dart';

final farmerProfileRemoteDataSourceProvider =
    Provider<FarmerProfileRemoteDataSource>((ref) {
      return FarmerProfileRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final farmerProfileRepositoryProvider = Provider<FarmerProfileRepository>((
  ref,
) {
  return FarmerProfileRepositoryImpl(
    ref.watch(farmerProfileRemoteDataSourceProvider),
  );
});

class FarmerProfileState {
  const FarmerProfileState({
    this.isLoading = true,
    this.profile,
    this.message,
    this.isError = false,
  });

  final bool isLoading;
  final FarmerProfileItem? profile;
  final String? message;
  final bool isError;

  FarmerProfileState copyWith({
    bool? isLoading,
    FarmerProfileItem? profile,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearProfile = false,
  }) {
    return FarmerProfileState(
      isLoading: isLoading ?? this.isLoading,
      profile: clearProfile ? null : (profile ?? this.profile),
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final farmerProfileControllerProvider =
    StateNotifierProvider.autoDispose<
      FarmerProfileController,
      FarmerProfileState
    >((ref) {
      return FarmerProfileController(ref);
    });

class FarmerProfileController extends StateNotifier<FarmerProfileState> {
  FarmerProfileController(this._ref) : super(const FarmerProfileState()) {
    load();
  }

  final Ref _ref;

  FarmerProfileRepository get _repo =>
      _ref.read(farmerProfileRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearMessage: true);
    try {
      final prefs = _ref.read(prefsServiceProvider);
      final profile = await _repo.getProfile(mpCode: prefs.mpCode);
      state = state.copyWith(isLoading: false, profile: profile);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        clearProfile: true,
        message: failure.message,
        isError: true,
      );
    }
  }
}
