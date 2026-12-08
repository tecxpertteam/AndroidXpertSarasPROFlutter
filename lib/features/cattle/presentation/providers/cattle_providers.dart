import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../data/datasources/cattle_remote_datasource.dart';
import '../../data/models/cattle_models.dart';
import '../../data/repositories/cattle_repository_impl.dart';
import '../../domain/repositories/cattle_repository.dart';

final cattleRemoteDataSourceProvider = Provider<CattleRemoteDataSource>((ref) {
  return CattleRemoteDataSourceImpl(
    client: ref.watch(dioClientProvider),
    prefs: ref.watch(prefsServiceProvider),
  );
});

final cattleRepositoryProvider = Provider<CattleRepository>((ref) {
  return CattleRepositoryImpl(ref.watch(cattleRemoteDataSourceProvider));
});

const cattleStatuses = ['None', 'Dry', 'Milk'];

class CattleAnimalRow {
  const CattleAnimalRow({
    required this.type,
    required this.lineNo,
    this.count = '',
    this.breed = '',
    this.status = 'None',
  });

  final String type;
  final String lineNo;
  final String count;
  final String breed;
  final String status;

  CattleAnimalRow copyWith({String? count, String? breed, String? status}) {
    return CattleAnimalRow(
      type: type,
      lineNo: lineNo,
      count: count ?? this.count,
      breed: breed ?? this.breed,
      status: status ?? this.status,
    );
  }
}

class CattleFormState {
  const CattleFormState({
    this.isBusy = false,
    this.milchCount = '',
    this.animals = const [
      CattleAnimalRow(type: 'Cow', lineNo: '1'),
      CattleAnimalRow(type: 'Buffalo', lineNo: '2'),
      CattleAnimalRow(type: 'Camel', lineNo: '3'),
      CattleAnimalRow(type: 'Goat', lineNo: '4'),
    ],
    this.message,
    this.isError = false,
    this.saved = false,
  });

  final bool isBusy;
  final String milchCount;
  final List<CattleAnimalRow> animals;
  final String? message;
  final bool isError;
  final bool saved;

  CattleFormState copyWith({
    bool? isBusy,
    String? milchCount,
    List<CattleAnimalRow>? animals,
    String? message,
    bool? isError,
    bool? saved,
    bool clearMessage = false,
  }) {
    return CattleFormState(
      isBusy: isBusy ?? this.isBusy,
      milchCount: milchCount ?? this.milchCount,
      animals: animals ?? this.animals,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
      saved: saved ?? this.saved,
    );
  }
}

final cattleFormControllerProvider =
    StateNotifierProvider.autoDispose<CattleFormController, CattleFormState>((
      ref,
    ) {
      return CattleFormController(ref);
    });

class CattleFormController extends StateNotifier<CattleFormState> {
  CattleFormController(this._ref) : super(const CattleFormState());

  final Ref _ref;

  CattleRepository get _repo => _ref.read(cattleRepositoryProvider);

  void setMilchCount(String value) {
    state = state.copyWith(milchCount: value, clearMessage: true);
  }

  void updateAnimal(int index, {String? count, String? breed, String? status}) {
    final list = List<CattleAnimalRow>.from(state.animals);
    list[index] = list[index].copyWith(
      count: count,
      breed: breed,
      status: status,
    );
    state = state.copyWith(animals: list, clearMessage: true);
  }

  String? _validate() {
    final anyCount = state.animals.any((a) => a.count.trim().isNotEmpty);
    if (!anyCount) return 'Please enter count for at least one animal';
    if (state.milchCount.trim().isEmpty) {
      return 'Please enter milch animal count';
    }
    final milch = int.tryParse(state.milchCount.trim());
    if (milch == null) return 'Please enter a valid milch animal count';

    var sum = 0;
    for (final a in state.animals) {
      final c = int.tryParse(a.count.trim()) ?? 0;
      if (c > 0) sum += c;
    }
    if (sum <= 0) return 'Please enter count for at least one animal';
    if (sum != milch) {
      return 'Sum of animal counts ($sum) must equal milch count ($milch)';
    }
    return null;
  }

  Future<void> save() async {
    final error = _validate();
    if (error != null) {
      state = state.copyWith(message: error, isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    final prefs = _ref.read(prefsServiceProvider);
    final mpCode = prefs.mpCode;
    if (mpCode.isEmpty) {
      state = state.copyWith(
        isBusy: false,
        message: 'MP code not found',
        isError: true,
      );
      return;
    }

    final rows = <Map<String, dynamic>>[];
    for (final a in state.animals) {
      final count = int.tryParse(a.count.trim()) ?? 0;
      if (count <= 0) continue;
      rows.add({
        'MPCode': mpCode,
        'TypeOfAnimal': a.type,
        'CountOfAnimal': a.count.trim(),
        'BreedOfAnimal': a.breed.trim(),
        'Status': a.status,
        'LineNo': a.lineNo,
      });
    }

    final saveError = await _repo.saveCattleData(
      milchAnimalCount: state.milchCount.trim(),
      rows: rows,
    );
    if (saveError != null) {
      state = state.copyWith(isBusy: false, message: saveError, isError: true);
      return;
    }
    state = state.copyWith(
      isBusy: false,
      saved: true,
      message: 'Cattle data saved successfully',
      isError: false,
    );
  }
}

class CattleRegisterState {
  const CattleRegisterState({
    this.isLoading = true,
    this.rows = const [],
    this.message,
    this.isError = false,
  });

  final bool isLoading;
  final List<CattleListItem> rows;
  final String? message;
  final bool isError;

  CattleRegisterState copyWith({
    bool? isLoading,
    List<CattleListItem>? rows,
    String? message,
    bool? isError,
    bool clearMessage = false,
  }) {
    return CattleRegisterState(
      isLoading: isLoading ?? this.isLoading,
      rows: rows ?? this.rows,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final cattleRegisterControllerProvider =
    StateNotifierProvider.autoDispose<
      CattleRegisterController,
      CattleRegisterState
    >((ref) {
      return CattleRegisterController(ref);
    });

class CattleRegisterController extends StateNotifier<CattleRegisterState> {
  CattleRegisterController(this._ref) : super(const CattleRegisterState()) {
    load();
  }

  final Ref _ref;

  CattleRepository get _repo => _ref.read(cattleRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearMessage: true);
    try {
      final mpCode = _ref.read(prefsServiceProvider).mpCode;
      if (mpCode.isEmpty) {
        state = state.copyWith(
          isLoading: false,
          rows: const [],
          message: 'MP code not found',
          isError: true,
        );
        return;
      }
      final rows = await _repo.getCattleList(mpCode: mpCode);
      state = state.copyWith(isLoading: false, rows: rows);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        rows: const [],
        message: failure.message,
        isError: true,
      );
    }
  }
}
