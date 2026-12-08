import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../../dbt_entry/data/models/dbt_entry_models.dart';
import '../../domain/repositories/farmer_shift_repository.dart';
import '../datasources/farmer_shift_remote_datasource.dart';
import '../models/farmer_shift_models.dart';

class FarmerShiftRepositoryImpl
    with BaseRepository
    implements FarmerShiftRepository {
  FarmerShiftRepositoryImpl(this._remote);

  final FarmerShiftRemoteDataSource _remote;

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
      final list = response.mpData ?? const [];
      if (list.isEmpty) {
        throw ServerException(
          message: response.errorMsg?.isNotEmpty == true
              ? response.errorMsg!
              : 'No farmers found',
        );
      }
      if ((list.first.result ?? '').toLowerCase() == 'false') {
        throw ServerException(
          message: response.errorMsg?.isNotEmpty == true
              ? response.errorMsg!
              : 'Unable to load farmers',
        );
      }
      return list;
    });
  }

  @override
  Future<bool> showRateAmount() {
    return safeApiCall(() async {
      final response = await _remote.getFixedParameter(
        strType: ApiParams.showRateAmountFarmerCollection,
        strCode: ApiParams.showRateAmountFarmerCollection,
      );
      return response.getFixedParameter?.firstOrNull?.description == '1';
    });
  }

  @override
  Future<List<String>> getUomOptions() {
    return safeApiCall(() async {
      final response = await _remote.getFixedParameter(
        strType: ApiParams.androidFarmerCollection,
        strCode: ApiParams.uomOption,
      );
      final desc = response.getFixedParameter?.firstOrNull?.description ?? '';
      if (desc == '1') return const ['LTR'];
      if (desc == '2') return const ['KG'];
      return const ['LTR', 'KG'];
    });
  }

  @override
  Future<FatSnfItem?> getQtyFatSnf({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String date,
    required String shift,
    required String milkType,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getQtyFatSnf(
        mccCode: mccCode,
        vlcCode: vlcCode,
        mpUploaderCode: mpUploaderCode,
        date: date,
        shift: shift,
        milkType: milkType,
      );
      return response.items?.firstOrNull;
    });
  }

  @override
  Future<List<ShiftSummaryRow>> getShiftSummary({
    required String mccCode,
    required String vlcCode,
    required String date,
    required String shift,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getShiftSummary(
        mccCode: mccCode,
        vlcCode: vlcCode,
        date: date,
        shift: shift,
      );
      return response.rows ?? const [];
    });
  }

  @override
  Future<ShiftTotalItem?> getShiftSummaryTotal({
    required String mccCode,
    required String vlcCode,
    required String date,
    required String shift,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getShiftSummaryTotal(
        mccCode: mccCode,
        vlcCode: vlcCode,
        date: date,
        shift: shift,
      );
      return response.totals?.firstOrNull;
    });
  }

  @override
  Future<String?> deleteData({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String date,
    required String shift,
    required String milkType,
  }) async {
    try {
      final response = await safeApiCall(
        () => _remote.deleteData(
          mccCode: mccCode,
          vlcCode: vlcCode,
          mpUploaderCode: mpUploaderCode,
          date: date,
          shift: shift,
          milkType: milkType,
        ),
      );
      if ((response.response ?? '').toLowerCase() == 'success') return null;
      return response.error ?? response.response ?? 'Unable to delete';
    } catch (e) {
      return ErrorHandler.mapExceptionToFailure(e).message;
    }
  }

  @override
  Future<String?> saveEntry({
    required String mccCode,
    required String vlcCode,
    required String currentUserCode,
    required Map<String, dynamic> record,
  }) async {
    try {
      final response = await safeApiCall(
        () => _remote.saveBulk(
          mccCode: mccCode,
          vlcCode: vlcCode,
          currentUserCode: currentUserCode,
          jsonData: [record],
        ),
      );
      final loving = response.loving?.firstOrNull;
      if ((loving?.result ?? '').toLowerCase() == 'true') return null;
      return loving?.errorCode?.isNotEmpty == true
          ? loving!.errorCode
          : (response.response ?? 'Unable to save');
    } catch (e) {
      return ErrorHandler.mapExceptionToFailure(e).message;
    }
  }

  @override
  Future<({String? error, String? rate, String? amount})> saveIotEntry({
    required String mccCode,
    required String vlcCode,
    required String currentUserCode,
    required String mpUploaderCode,
    required String date,
    required String shift,
    required String milkType,
    required String qty,
    required String fat,
    required String snf,
    required String currentLat,
    required String currentLong,
    required String uom,
  }) async {
    try {
      final data = await safeApiCall(
        () => _remote.saveMpData(
          mccCode: mccCode,
          vlcCode: vlcCode,
          currentUserCode: currentUserCode,
          mpUploaderCode: mpUploaderCode,
          date: date,
          shift: shift,
          milkType: milkType,
          qty: qty,
          fat: fat,
          snf: snf,
          currentLat: currentLat,
          currentLong: currentLong,
          uom: uom,
        ),
      );
      final loving = data['Loving'];
      if (loving is! List || loving.isEmpty) {
        return (error: 'Unable to save', rate: null, amount: null);
      }
      final first = loving.first;
      if (first is! Map) {
        return (error: 'Unable to save', rate: null, amount: null);
      }
      final map = Map<String, dynamic>.from(first);
      if ((map['Result']?.toString() ?? '').toLowerCase() != 'true') {
        return (
          error: map['ERROR_Code']?.toString() ?? 'Unable to save',
          rate: null,
          amount: null,
        );
      }
      final codes = map['Response_Code'];
      String? rate;
      String? amount;
      if (codes is List && codes.isNotEmpty && codes.first is Map) {
        final code = Map<String, dynamic>.from(codes.first as Map);
        rate = code['Rate']?.toString();
        amount = code['Amount']?.toString();
      }
      return (error: null, rate: rate, amount: amount);
    } catch (e) {
      return (
        error: ErrorHandler.mapExceptionToFailure(e).message,
        rate: null,
        amount: null,
      );
    }
  }
}
