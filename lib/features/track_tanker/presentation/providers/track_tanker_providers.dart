import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../data/datasources/track_tanker_remote_datasource.dart';
import '../../data/models/track_tanker_models.dart';
import '../../data/repositories/track_tanker_repository_impl.dart';
import '../../domain/repositories/track_tanker_repository.dart';
import '../../domain/track_tanker_route.dart';

final trackTankerRemoteDataSourceProvider =
    Provider<TrackTankerRemoteDataSource>((ref) {
      return TrackTankerRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final trackTankerRepositoryProvider = Provider<TrackTankerRepository>((ref) {
  return TrackTankerRepositoryImpl(
    ref.watch(trackTankerRemoteDataSourceProvider),
  );
});

class TrackTankerState {
  const TrackTankerState({
    this.isLoading = true,
    this.points = const [],
    this.message,
    this.isError = false,
    this.isPolling = false,
  });

  final bool isLoading;
  final List<TrackTankerLocationItem> points;
  final String? message;
  final bool isError;
  final bool isPolling;

  TrackTankerLocationItem? get latest => points.isEmpty ? null : points.first;

  List<TrackTankerLocationItem> get routePoints =>
      buildRouteFromHistory(points);

  bool get ignitionOn => latest?.ignition == true;

  TrackTankerState copyWith({
    bool? isLoading,
    List<TrackTankerLocationItem>? points,
    String? message,
    bool? isError,
    bool? isPolling,
    bool clearMessage = false,
  }) {
    return TrackTankerState(
      isLoading: isLoading ?? this.isLoading,
      points: points ?? this.points,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
      isPolling: isPolling ?? this.isPolling,
    );
  }
}

final trackTankerControllerProvider =
    StateNotifierProvider.autoDispose<TrackTankerController, TrackTankerState>(
      (ref) => TrackTankerController(ref),
    );

class TrackTankerController extends StateNotifier<TrackTankerState> {
  TrackTankerController(this._ref) : super(const TrackTankerState()) {
    refresh();
  }

  final Ref _ref;
  Timer? _pollTimer;

  TrackTankerRepository get _repo => _ref.read(trackTankerRepositoryProvider);

  Future<void> refresh({bool silent = false}) async {
    if (!silent) {
      state = state.copyWith(isLoading: true, clearMessage: true);
    }
    try {
      final points = await _repo.getLocationPoints();
      if (!mounted) return;
      final ignition = points.isNotEmpty && points.first.ignition == true;
      state = state.copyWith(
        isLoading: false,
        points: points,
        isPolling: ignition,
        clearMessage: true,
      );
      if (ignition) {
        _startPolling();
      } else {
        _stopPolling();
      }
    } catch (e) {
      if (!mounted) return;
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        message: failure.message,
        isError: true,
        isPolling: false,
      );
      _stopPolling();
    }
  }

  void _startPolling() {
    _pollTimer ??= Timer.periodic(const Duration(minutes: 2), (_) {
      refresh(silent: true);
    });
  }

  void _stopPolling() {
    _pollTimer?.cancel();
    _pollTimer = null;
  }

  @override
  void dispose() {
    _stopPolling();
    super.dispose();
  }
}
