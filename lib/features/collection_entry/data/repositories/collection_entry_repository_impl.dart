import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/base_repository.dart';
import '../../../bmc_truck_sheet/data/models/bmc_truck_sheet_models.dart';
import '../../domain/repositories/collection_entry_repository.dart';
import '../datasources/collection_entry_remote_datasource.dart';
import '../models/collection_entry_models.dart';

class CollectionEntryRepositoryImpl
    with BaseRepository
    implements CollectionEntryRepository {
  CollectionEntryRepositoryImpl(this._remote);

  final CollectionEntryRemoteDataSource _remote;

  @override
  Future<List<ShiftVlcItem>> getVlcListWithShift({required String mccCode}) {
    return safeApiCall(() async {
      final response = await _remote.getVlcListWithShift(mccCode: mccCode);
      final list = response.vlcData ?? const [];
      if (list.isNotEmpty &&
          (list.first.result ?? '').toLowerCase() == 'false') {
        throw const ServerException(message: 'Unable to load DCS shift list');
      }
      return list;
    });
  }

  @override
  Future<List<VlcListOtherItem>> getVlcListOfOthersBmc({
    required String mccCode,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getVlcListOfOthersBmc(mccCode: mccCode);
      final list = response.vlcData ?? const [];
      if (list.isNotEmpty &&
          (list.first.result ?? '').toLowerCase() == 'false') {
        throw const ServerException(message: 'Unable to load other DCS list');
      }
      return list;
    });
  }

  @override
  Future<bool> isAddPostEnabled() async {
    try {
      final response = await safeApiCall(_remote.getAddPostFunctionality);
      final desc =
          response.getFixedParameter?.firstOrNull?.description?.trim() ?? '';
      return desc == '1';
    } catch (_) {
      // Native ERROR → show both buttons.
      return true;
    }
  }

  @override
  Future<List<DcsMobileRow>> getDcsMobileData({
    required String mccCode,
    required String iDate,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getDcsMobileData(
        mccCode: mccCode,
        iDate: iDate,
      );
      final loving = response.loving?.firstOrNull;
      return loving?.responseDcs ?? const [];
    });
  }

  @override
  Future<String?> saveDcsMobileData({
    required String mccCode,
    required String iDate,
    required List<Map<String, dynamic>> arrDcs,
  }) async {
    try {
      final response = await safeApiCall(
        () => _remote.saveDcsMobileData(
          jsonData: {'MCC_Code': mccCode, 'IDate': iDate, 'ArrDCS': arrDcs},
        ),
      );
      final loving = response.loving?.firstOrNull;
      if (loving?.result == true) return null;
      return loving?.errorCode?.isNotEmpty == true
          ? loving!.errorCode
          : 'Unable to save DCS collection';
    } catch (e) {
      return ErrorHandler.mapExceptionToFailure(e).message;
    }
  }

  @override
  Future<List<BmcDcsFixedParamItem>> getFixedParameterBmcDcs() {
    return safeApiCall(() async {
      final response = await _remote.getFixedParameterBmcDcs();
      return response.items ?? const [];
    });
  }

  @override
  Future<String?> getServerDateTime() {
    return safeApiCall(() async {
      final response = await _remote.getServerDateTime();
      return response.loving?.firstOrNull?.responseDate;
    });
  }

  @override
  Future<List<BmcRouteItem>> getBmcBulkRoutes({required String mccCode}) {
    return safeApiCall(() async {
      final response = await _remote.getBmcBulkRoutes(mccCode: mccCode);
      final list = response.routes ?? const [];
      if (list.isEmpty) {
        throw ServerException(
          message: response.error?.isNotEmpty == true
              ? response.error!
              : 'No routes found',
        );
      }
      return list;
    });
  }

  @override
  Future<String?> saveBmcTrip({
    required String mccCode,
    required String iDate,
    required String routeCode,
    required String vehicleNo,
    required String tripNo,
    required String qty,
    required String fatKg,
    required String snfKg,
    required String fat,
    required String snf,
    required String temp,
  }) async {
    try {
      final response = await safeApiCall(
        () => _remote.saveBmcTrip(
          jsonData: {
            'MCC_Code': mccCode,
            'IDate': iDate,
            'Route_Code': routeCode,
            'Vehicle_No': vehicleNo,
            'Trip_No': tripNo,
            'Qty': qty,
            'FATKG': fatKg,
            'SNFKG': snfKg,
            'FAT': fat,
            'SNF': snf,
            'Temp': temp,
          },
        ),
      );
      if ((response.response ?? '').toLowerCase() == 'success') {
        return null;
      }
      return response.error ?? response.response ?? 'Unable to save BMC trip';
    } catch (e) {
      return ErrorHandler.mapExceptionToFailure(e).message;
    }
  }

  @override
  Future<BmcTripRow?> getBmcTripData({
    required String mccCode,
    required String routeCode,
    required String iDate,
    required String tripNo,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getBmcTripData(
        mccCode: mccCode,
        routeCode: routeCode,
        iDate: iDate,
        tripNo: tripNo,
      );
      final loving = response.loving?.firstOrNull;
      if ((loving?.result ?? '').toLowerCase() != 'true') return null;
      return loving?.responseCode?.firstOrNull;
    });
  }

  @override
  Future<BmcTruckSheetData> getBmcDcsDayData({
    required String mccCode,
    required String iDate,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getBmcDcsDayData(
        mccCode: mccCode,
        iDate: iDate,
      );
      final loving = response.loving?.firstOrNull;
      if (loving == null) {
        return const BmcTruckSheetData();
      }
      if ((loving.result ?? '').toLowerCase() == 'false') {
        throw ServerException(
          message: loving.errorCode?.isNotEmpty == true
              ? loving.errorCode!
              : 'No data found',
        );
      }
      return BmcTruckSheetData(
        header: loving.responseCode?.firstOrNull,
        trips: loving.responseTrip ?? const [],
        dcsRows: loving.responseDcs ?? const [],
      );
    });
  }

  @override
  Future<String?> saveBmcDcsDay({
    required Map<String, dynamic> jsonData,
  }) async {
    try {
      final response = await safeApiCall(
        () => _remote.saveBmcDcsDay(jsonData: jsonData),
      );
      final loving = response.loving?.firstOrNull;
      if (loving?.result == true) {
        return loving?.responseCode?.firstOrNull?.pkId;
      }
      throw ServerException(
        message: loving?.errorCode?.isNotEmpty == true
            ? loving!.errorCode!
            : 'Unable to save BMC collection',
      );
    } on Failure catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(
        message: ErrorHandler.mapExceptionToFailure(e).message,
      );
    }
  }

  @override
  Future<String?> postBmcDcsDay({required String pkId}) async {
    try {
      final response = await safeApiCall(
        () => _remote.postBmcDcsDay(pkId: pkId),
      );
      final loving = response.loving?.firstOrNull;
      final ok =
          (loving?.result ?? response.result ?? '').toString().toLowerCase() ==
          'true';
      if (ok) return null;
      return loving?.errorCode ??
          loving?.responseCode ??
          response.error ??
          'Unable to post BMC collection';
    } catch (e) {
      return ErrorHandler.mapExceptionToFailure(e).message;
    }
  }

  @override
  Future<List<BmcSiloOption>> getBmcSiloOptions({required String mccCode}) {
    return safeApiCall(() async {
      final response = await _remote.getBmcSiloDetail(mccCode: mccCode);
      final items = response.items ?? const [];
      if (items.isEmpty || (items.first.result ?? '').toLowerCase() != 'true') {
        throw const ServerException(message: 'Unable to load silo list');
      }
      return items.where((i) => (i.siloArea ?? '').trim().isNotEmpty).map((i) {
        final area = (i.siloArea ?? '').trim();
        final areaLabel = area.contains('.') ? area.split('.').first : area;
        final desc = (i.siloDesc ?? '').trim();
        return BmcSiloOption(
          label: '$areaLabel [$desc]',
          siloCapacity: areaLabel,
          gazeReadingCode: (i.gazeReadingCode ?? '').trim(),
        );
      }).toList();
    });
  }

  @override
  Future<String?> getBmcSiloQtyFromGaze({
    required String gazeReadingCode,
    required String reading,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getBmcSiloQtyFromGaze(
        gazeReadingCode: gazeReadingCode,
        reading: reading,
      );
      final item = response.items?.firstOrNull;
      if ((item?.result ?? '').toLowerCase() != 'true') {
        throw const ServerException(message: 'Invalid Gaze Reading');
      }
      return item?.value;
    });
  }

  @override
  Future<List<String>> getAllTankerNos({required String mccCode}) {
    return safeApiCall(() async {
      final response = await _remote.getAllTankerList(mccCode: mccCode);
      final list = response.tankers ?? const [];
      if (list.isNotEmpty &&
          (list.first.result ?? '').toLowerCase() != 'true') {
        throw const ServerException(message: 'Unable to load tanker list');
      }
      return list
          .map((e) => (e.tankerNo ?? '').trim())
          .where((e) => e.isNotEmpty)
          .toList();
    });
  }
}
