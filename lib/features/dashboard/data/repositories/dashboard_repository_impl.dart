import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/base_repository.dart';
import '../../../../core/services/json_cache_store.dart';
import '../../../../core/services/prefs_service.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/dashboard_remote_datasource.dart';
import '../models/banner_models.dart';
import '../models/customer_care_models.dart';

class DashboardRepositoryImpl
    with BaseRepository
    implements DashboardRepository {
  DashboardRepositoryImpl({
    required DashboardRemoteDataSource remote,
    required PrefsService prefs,
    required JsonCacheStore cache,
  }) : _remote = remote,
       _prefs = prefs,
       _cache = cache;

  final DashboardRemoteDataSource _remote;
  final PrefsService _prefs;
  final JsonCacheStore _cache;

  @override
  Future<CustomerCareItem> getCustomerCare() async {
    try {
      final item = await safeApiCall(() async {
        final response = await _remote.getCustomerCare();
        final items = response.items ?? const [];
        if (items.isEmpty) {
          throw const ServerException(message: 'Customer care not available');
        }
        final first = items.first;
        if ((first.result ?? '').toLowerCase() != 'true') {
          throw const ServerException(message: 'Customer care not available');
        }
        return first;
      });
      await _cache.putJsonMap(CacheKeys.customerCare, item.toJson());
      return item;
    } on NetworkFailure {
      final cached = _cache.getJsonMap(CacheKeys.customerCare);
      if (cached != null) return CustomerCareItem.fromJson(cached);
      rethrow;
    }
  }

  @override
  Future<List<LedgerDashboardItem>> getLedgerDashboard() {
    return safeApiCall(() async {
      final vlc = _prefs.getString(StorageKeys.prefVlcCodeUploader);
      final response = await _remote.getLedgerDashboard(vlcUploaderCode: vlc);
      final err = response.error?.trim();
      if (err != null &&
          err.isNotEmpty &&
          (response.items == null || response.items!.isEmpty)) {
        throw ServerException(message: err);
      }
      final items = response.items ?? const [];
      return items
          .where((e) => (e.date ?? '').trim().isNotEmpty)
          .toList(growable: false);
    });
  }

  @override
  Future<void> loadDashboardSettings() async {
    // Soft-fail each flag like native observers (ERROR → default "0").
    await _loadFlag(
      strType: ApiParams.androidMpEntry,
      strCode: ApiParams.multipleScreen,
      key: StorageKeys.prefDescription,
      invertZeroMeansOff: false,
      oneMeansOn: true,
    );

    await _loadFlag(
      strType: ApiParams.androidMpMaster,
      strCode: ApiParams.farmerLevelCollection,
      key: StorageKeys.prefShowFarmer,
      invertZeroMeansOff: true,
    );

    await _loadFlag(
      strType: ApiParams.collectionEntrySettings,
      strCode: ApiParams.viewDcsMilkPurchaseRegister,
      key: StorageKeys.viewDcsMilk,
      invertZeroMeansOff: true,
    );

    await _loadFlag(
      strType: ApiParams.androidDbtDailyFarmer,
      strCode: ApiParams.androidDbtDailyFarmer,
      key: StorageKeys.prefDbtDcsApprove,
      invertZeroMeansOff: false,
      saveRaw: true,
    );

    try {
      final decimal = await _remote.getFixedParameter(
        strType: ApiParams.androidMpEntry,
        strCode: ApiParams.qtyDecimalPlaces,
      );
      final value = decimal.getFixedParameter?.firstOrNull?.description;
      if (value != null) {
        await _prefs.save(StorageKeys.prefDecimalSetting, value);
      }
    } catch (_) {}
  }

  Future<void> _loadFlag({
    required String strType,
    required String strCode,
    required String key,
    required bool invertZeroMeansOff,
    bool oneMeansOn = false,
    bool saveRaw = false,
  }) async {
    try {
      final response = await _remote.getFixedParameter(
        strType: strType,
        strCode: strCode,
      );
      final description = response.getFixedParameter?.firstOrNull?.description;
      if (description == null) {
        await _prefs.save(key, '0');
        return;
      }
      if (saveRaw) {
        await _prefs.save(key, description);
        return;
      }
      if (oneMeansOn) {
        await _prefs.save(key, description == '1' ? '1' : '0');
        return;
      }
      if (invertZeroMeansOff) {
        await _prefs.save(key, description == '0' ? '0' : '1');
        return;
      }
      await _prefs.save(key, description);
    } catch (_) {
      // Preserve last known flag when offline / refresh fails.
      if (_prefs.getString(key).isEmpty) {
        await _prefs.save(key, '0');
      }
    }
  }
}
