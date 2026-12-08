import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/dbt_approve_repository.dart';
import '../datasources/dbt_approve_remote_datasource.dart';

class DbtApproveRepositoryImpl
    with BaseRepository
    implements DbtApproveRepository {
  DbtApproveRepositoryImpl(this._remote);

  final DbtApproveRemoteDataSource _remote;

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
  Future<DbtRecoSnapshot> getRecoStatus({
    required String vlcCode,
    required String fromDate,
    required String toDate,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getRecoStatus(
        vlcCode: vlcCode,
        fromDate: fromDate,
        toDate: toDate,
      );
      final loving = response.loving?.firstOrNull;
      final item = loving?.responseCode?.firstOrNull;
      if (loving?.result != true || item == null) {
        // Native DbtApproveActivity: qty fields go to 0.0, toast ERROR_Code,
        // To Date stays as the payment-cycle date.
        return DbtRecoSnapshot(
          qty: '0.0',
          mpQty: '0.0',
          upQty: '0.0',
          downQty: '0.0',
          pkId: '',
          locked: false,
          errorMessage: loving?.errorMsg?.isNotEmpty == true
              ? loving!.errorMsg!
              : 'No Data Found',
        );
      }
      final diff = item.diffQty ?? 0;
      final up = diff > 0 ? diff.toString() : '0.0';
      final down = diff < 0 ? diff.abs().toString() : '0.0';
      return DbtRecoSnapshot(
        qty: (item.qty ?? 0).toString(),
        mpQty: (item.mpQty ?? 0).toString(),
        upQty: up,
        downQty: down,
        pkId: item.pkId?.toString() ?? '',
        locked: item.status?.toString() == '1',
      );
    });
  }

  @override
  Future<({String message1, String message2})> getCustomMessages() {
    return safeApiCall(() async {
      final response = await _remote.getCustomMessages();
      final codes = response.loving?.firstOrNull?.responseCode;
      if (codes == null || codes.isEmpty) {
        throw ServerException(
          message: response.errorMsg?.isNotEmpty == true
              ? response.errorMsg!
              : 'No data received',
        );
      }
      return (
        message1: codes.isNotEmpty ? (codes[0].description ?? '') : '',
        message2: codes.length > 1 ? (codes[1].description ?? '') : '',
      );
    });
  }

  @override
  Future<String?> approve({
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
