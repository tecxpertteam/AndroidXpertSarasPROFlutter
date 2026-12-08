import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/cattle_repository.dart';
import '../datasources/cattle_remote_datasource.dart';
import '../models/cattle_models.dart';

class CattleRepositoryImpl with BaseRepository implements CattleRepository {
  CattleRepositoryImpl(this._remote);

  final CattleRemoteDataSource _remote;

  @override
  Future<List<CattleListItem>> getCattleList({required String mpCode}) {
    return safeApiCall(() async {
      final response = await _remote.getCattleList(mpCode: mpCode);
      final list = response.cattleList ?? const [];
      if (list.isEmpty) {
        throw ServerException(
          message: response.error?.isNotEmpty == true
              ? response.error!
              : 'No cattle records found',
        );
      }
      return list;
    });
  }

  @override
  Future<String?> saveCattleData({
    required String milchAnimalCount,
    required List<Map<String, dynamic>> rows,
  }) async {
    try {
      final response = await safeApiCall(
        () => _remote.saveCattleData(
          milchAnimalCount: milchAnimalCount,
          jsonData: rows,
        ),
      );
      final loving = response.loving?.firstOrNull;
      if (loving?.result == true) return null;
      // Native accepts any non-null body; treat missing Loving as success too.
      if (response.loving == null || response.loving!.isEmpty) {
        if (response.error?.isNotEmpty == true) return response.error;
        return null;
      }
      return loving?.errorCode?.isNotEmpty == true
          ? loving!.errorCode
          : (response.error ?? 'Unable to save cattle data');
    } catch (e) {
      return ErrorHandler.mapExceptionToFailure(e).message;
    }
  }
}
