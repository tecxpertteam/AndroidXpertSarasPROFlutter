import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/approved_dbt_repository.dart';
import '../datasources/approved_dbt_remote_datasource.dart';
import '../models/approved_dbt_models.dart';

class ApprovedDbtRepositoryImpl
    with BaseRepository
    implements ApprovedDbtRepository {
  ApprovedDbtRepositoryImpl(ApprovedDbtRemoteDataSource remote)
    : _remote = remote;

  final ApprovedDbtRemoteDataSource _remote;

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
  Future<({String billedQty, bool locked, String pkId})> getBilledQty({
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
        return (billedQty: '0', locked: false, pkId: '');
      }
      return (
        billedQty: item.qty ?? '0',
        locked: item.status?.toString() == '1',
        pkId: item.pkId?.toString() ?? '',
      );
    });
  }

  @override
  Future<List<BulkFarmerItem>> getBulkFarmers({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getBulkData(
        mccCode: mccCode,
        vlcCode: vlcCode,
        fromDate: fromDate,
      );
      final list = response.farmers;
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
  Future<String?> saveBulk({
    required String vlcCode,
    required String mccCode,
    required String fromDate,
    required String toDate,
    required List<BulkFarmerItem> farmers,
  }) {
    return safeApiCall(() async {
      final jsonData = _remote.buildBulkJson(
        vlcCode: vlcCode,
        mccCode: mccCode,
        fromDate: fromDate,
        toDate: toDate,
        farmers: farmers,
      );
      final response = await _remote.saveBulkData(jsonData: jsonData);
      if (response.response?.toLowerCase() == 'success') {
        return null;
      }
      return response.error?.isNotEmpty == true
          ? response.error
          : 'Unable to save bulk data';
    });
  }

  @override
  Future<String?> dayWiseApprove({
    required String vlcCode,
    required String pkId,
    required String latitude,
    required String longitude,
    required String address,
  }) {
    return safeApiCall(() async {
      final response = await _remote.dayWiseApprove(
        vlcCode: vlcCode,
        pkId: pkId,
        latitude: latitude,
        longitude: longitude,
        address: address,
      );
      final item = response.loving?.firstOrNull;
      if (item?.result == true) {
        return null;
      }
      return item?.errorCode?.isNotEmpty == true
          ? item!.errorCode
          : (response.errorMsg?.isNotEmpty == true
                ? response.errorMsg
                : 'Unable to approve');
    });
  }
}
