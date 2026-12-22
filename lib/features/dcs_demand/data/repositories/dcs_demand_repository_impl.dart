import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/base_repository.dart';
import '../../../../core/services/json_cache_store.dart';
import '../../domain/repositories/dcs_demand_repository.dart';
import '../datasources/dcs_demand_remote_datasource.dart';
import '../models/dcs_demand_models.dart';

class DcsDemandRepositoryImpl
    with BaseRepository
    implements DcsDemandRepository {
  DcsDemandRepositoryImpl({
    required DcsDemandRemoteDataSource remote,
    required JsonCacheStore cache,
  }) : _remote = remote,
       _cache = cache;

  final DcsDemandRemoteDataSource _remote;
  final JsonCacheStore _cache;

  @override
  Future<List<DemandItemCode>> getItemCodes() async {
    try {
      final list = await safeApiCall(() async {
        final response = await _remote.getItemCodes();
        final items = response.items ?? const [];
        if (items.isEmpty) {
          throw ServerException(
            message: response.errorMsg?.isNotEmpty == true
                ? response.errorMsg!
                : 'No items found',
          );
        }
        return items;
      });
      await _cache.putJsonList(
        CacheKeys.demandItemCodes,
        list.map((e) => e.toJson()).toList(growable: false),
      );
      return list;
    } on NetworkFailure {
      final cached = _cache.getJsonList(CacheKeys.demandItemCodes);
      if (cached != null && cached.isNotEmpty) {
        return cached.map(DemandItemCode.fromJson).toList(growable: false);
      }
      rethrow;
    }
  }

  @override
  Future<ItemPriceRow?> getItemPrice({
    required String date,
    required String itemCode,
    required String itemUom,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getItemPrice(
        date: date,
        itemCode: itemCode,
        itemUom: itemUom,
      );
      return response.prices?.firstOrNull;
    });
  }

  @override
  Future<List<DcsDemandRow>> getDemandReport({
    required String vendorCode,
    required String fromDate,
    required String toDate,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getDemandReport(
        vendorCode: vendorCode,
        fromDate: fromDate,
        toDate: toDate,
      );
      return response.rows ?? const [];
    });
  }

  @override
  Future<List<DcsApprovedDemandRow>> getApprovedReport({
    required String vendorCode,
    required String fromDate,
    required String toDate,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getApprovedReport(
        vendorCode: vendorCode,
        fromDate: fromDate,
        toDate: toDate,
      );
      return response.rows ?? const [];
    });
  }

  @override
  Future<String?> saveDemand({
    required String vendorCode,
    required String pkId,
    required Map<String, dynamic> row,
  }) async {
    try {
      final response = await safeApiCall(
        () => _remote.saveDemand(
          vendorCode: vendorCode,
          pkId: pkId,
          jsonData: [row],
        ),
      );
      if ((response.result ?? '').toLowerCase() == 'true') return null;
      return response.response ?? response.error ?? 'Failed to save demand';
    } catch (e) {
      return ErrorHandler.mapExceptionToFailure(e).message;
    }
  }

  @override
  Future<List<DcsAddDemandDataItem>> getDcsAddDemandData({
    required String vendorCode,
    required String date,
  }) async {
    return safeApiCall(() async {
      final response = await _remote.getDcsAddDemandData(
        vendorCode: vendorCode,
        date: date,
      );
      if ((response.result ?? '').toLowerCase() == 'false') {
        throw ServerException(
          message: response.errorMsg?.isNotEmpty == true
              ? response.errorMsg!
              : 'No items available',
        );
      }
      return response.demandDataList ?? const [];
    });
  }

  @override
  Future<String?> saveDcsAddDemandData({
    required String vendorCode,
    required String date,
    required List<Map<String, dynamic>> jsonData,
  }) async {
    try {
      final response = await safeApiCall(
        () => _remote.saveDcsAddDemandData(
          vendorCode: vendorCode,
          date: date,
          jsonData: jsonData,
        ),
      );
      if ((response.result ?? '').toLowerCase() == 'true') return null;
      return response.error ?? response.response ?? 'Failed to save demand';
    } catch (e) {
      return ErrorHandler.mapExceptionToFailure(e).message;
    }
  }
}
