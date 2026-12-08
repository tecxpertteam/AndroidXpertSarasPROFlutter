import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../data/datasources/farmer_registration_remote_datasource.dart';
import '../../data/models/farmer_registration_models.dart';
import '../../data/repositories/farmer_registration_repository_impl.dart';
import '../../domain/repositories/farmer_registration_repository.dart';

final farmerRegistrationRemoteDataSourceProvider =
    Provider<FarmerRegistrationRemoteDataSource>((ref) {
      return FarmerRegistrationRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final farmerRegistrationRepositoryProvider =
    Provider<FarmerRegistrationRepository>((ref) {
      return FarmerRegistrationRepositoryImpl(
        ref.watch(farmerRegistrationRemoteDataSourceProvider),
      );
    });

class FarmerListState {
  const FarmerListState({
    this.all = const [],
    this.visible = const [],
    this.query = '',
    this.isLoading = false,
    this.message,
    this.isError = false,
  });

  final List<FarmerListItem> all;
  final List<FarmerListItem> visible;
  final String query;
  final bool isLoading;
  final String? message;
  final bool isError;

  FarmerListState copyWith({
    List<FarmerListItem>? all,
    List<FarmerListItem>? visible,
    String? query,
    bool? isLoading,
    String? message,
    bool? isError,
    bool clearMessage = false,
  }) {
    return FarmerListState(
      all: all ?? this.all,
      visible: visible ?? this.visible,
      query: query ?? this.query,
      isLoading: isLoading ?? this.isLoading,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

class FarmerListController extends Notifier<FarmerListState> {
  FarmerRegistrationRepository get _repo =>
      ref.read(farmerRegistrationRepositoryProvider);

  @override
  FarmerListState build() => const FarmerListState();

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearMessage: true);
    try {
      final list = await _repo.getFarmerList();
      state = state.copyWith(
        all: list,
        visible: _filter(list, state.query),
        isLoading: false,
      );
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        all: const [],
        visible: const [],
        isLoading: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  void search(String query) {
    state = state.copyWith(query: query, visible: _filter(state.all, query));
  }

  List<FarmerListItem> _filter(List<FarmerListItem> source, String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return source;
    return source.where((item) {
      final code = (item.mpCodeVlcUploader ?? item.mpCode ?? '').toLowerCase();
      final name = (item.mpName ?? '').toLowerCase();
      return code.contains(q) || name.contains(q);
    }).toList();
  }
}

final farmerListControllerProvider =
    NotifierProvider<FarmerListController, FarmerListState>(
      FarmerListController.new,
    );
