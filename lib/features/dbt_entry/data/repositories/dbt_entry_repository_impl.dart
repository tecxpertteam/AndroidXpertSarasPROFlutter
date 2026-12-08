import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/dbt_entry_repository.dart';
import '../datasources/dbt_entry_remote_datasource.dart';
import '../models/dbt_entry_models.dart';

class DbtEntryRepositoryImpl with BaseRepository implements DbtEntryRepository {
  DbtEntryRepositoryImpl(this._remote);

  final DbtEntryRemoteDataSource _remote;

  @override
  Future<List<MpDataItem>> getActiveFarmers({
    required String mccCode,
    required String vlcCode,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getActiveFarmers(
        mccCode: mccCode,
        vlcCode: vlcCode,
      );
      final list = response.mpData;
      if (list == null || list.isEmpty) {
        throw ServerException(
          message: response.errorMsg?.isNotEmpty == true
              ? response.errorMsg!
              : 'No farmers found',
        );
      }
      return list;
    });
  }

  @override
  Future<String> getPaymentCycleToDate({
    required String mccCode,
    required String fromDate,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getPaymentCycle(
        mccCode: mccCode,
        fromDate: fromDate,
      );
      final code = response.paymentCycle?.firstOrNull?.code;
      if (code == null || code.isEmpty) {
        throw ServerException(
          message: response.error?.isNotEmpty == true
              ? response.error!
              : 'Payment cycle not found',
        );
      }
      return code;
    });
  }

  @override
  Future<({String billedQty, bool locked})> getBilledQty({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
    required String toDate,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getBilledQty(
        mccCode: mccCode,
        vlcCode: vlcCode,
        fromDate: fromDate,
        toDate: toDate,
      );
      final item = response.billedQty?.firstOrNull;
      if (item == null) {
        return (billedQty: '0', locked: false);
      }
      return (
        billedQty: item.qty ?? '0',
        locked: item.status?.toString() == '1',
      );
    });
  }

  @override
  Future<({String qty, String actualQty})> getFarmerQty({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String date,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getFarmerQty(
        mccCode: mccCode,
        vlcCode: vlcCode,
        mpUploaderCode: mpUploaderCode,
        date: date,
      );
      final loving = response.loving?.firstOrNull;
      final code = loving?.responseCode?.firstOrNull;
      var qty = code?.qty ?? '';
      if (qty.endsWith('.00')) {
        qty = qty.substring(0, qty.length - 3);
      }
      final actual = (code?.actualQty?.isNotEmpty == true)
          ? code!.actualQty!
          : '0.0';

      if (loving?.result?.toLowerCase() == 'true') {
        return (qty: qty, actualQty: actual);
      }
      return (qty: '', actualQty: actual);
    });
  }

  @override
  Future<({String farmers, String qty, String amount})> getSummary({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
    required String toDate,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getSummary(
        mccCode: mccCode,
        vlcCode: vlcCode,
        fromDate: fromDate,
        toDate: toDate,
      );
      final loving = response.loving?.firstOrNull;
      final code = loving?.responseCode?.firstOrNull;
      if (loving?.result?.toLowerCase() == 'true' && code != null) {
        return (
          farmers: code.samples ?? '0',
          qty: code.qty ?? '0',
          amount: code.amount ?? '0',
        );
      }
      return (farmers: '0', qty: '0', amount: '0');
    });
  }

  @override
  Future<String?> saveEntry({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String fromDate,
    required String toDate,
    required String qty,
    required String latitude,
    required String longitude,
    required String androidSecureId,
    required String deviceMfg,
    required String osVersion,
  }) {
    return safeApiCall(() async {
      final response = await _remote.saveEntry(
        mccCode: mccCode,
        vlcCode: vlcCode,
        mpUploaderCode: mpUploaderCode,
        fromDate: fromDate,
        toDate: toDate,
        qty: qty,
        latitude: latitude,
        longitude: longitude,
        androidSecureId: androidSecureId,
        deviceMfg: deviceMfg,
        osVersion: osVersion,
      );
      final loving = response.loving?.firstOrNull;
      if (loving?.result?.toLowerCase() == 'true') {
        return null; // success
      }
      return loving?.errorMsg?.isNotEmpty == true
          ? loving!.errorMsg
          : 'Unable to save entry';
    });
  }

  @override
  Future<String?> deleteEntry({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String fromDate,
    required String toDate,
  }) {
    return safeApiCall(() async {
      final response = await _remote.deleteEntry(
        mccCode: mccCode,
        vlcCode: vlcCode,
        mpUploaderCode: mpUploaderCode,
        fromDate: fromDate,
        toDate: toDate,
      );
      final loving = response.loving?.firstOrNull;
      if (loving?.result?.toLowerCase() == 'true') {
        return null;
      }
      return loving?.errorMsg?.isNotEmpty == true
          ? loving!.errorMsg
          : 'Unable to delete entry';
    });
  }
}
