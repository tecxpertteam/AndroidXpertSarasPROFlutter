import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../data/models/farmer_registration_models.dart';
import '../../domain/repositories/farmer_registration_repository.dart';
import 'farmer_list_providers.dart';

class FarmerFormArgs {
  const FarmerFormArgs({
    required this.isFrom,
    this.mpCode = '',
    this.janVerify = '',
    this.janAcc = '',
    this.janIfsc = '',
    this.janBankName = '',
  });

  /// Native: `plus` = create, `click` = edit.
  final String isFrom;
  final String mpCode;
  final String janVerify;
  final String janAcc;
  final String janIfsc;
  final String janBankName;

  bool get isEdit => isFrom == 'click';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FarmerFormArgs &&
          isFrom == other.isFrom &&
          mpCode == other.mpCode &&
          janVerify == other.janVerify &&
          janAcc == other.janAcc &&
          janIfsc == other.janIfsc &&
          janBankName == other.janBankName;

  @override
  int get hashCode => Object.hash(
        isFrom,
        mpCode,
        janVerify,
        janAcc,
        janIfsc,
        janBankName,
      );
}

class FarmerFormState {
  const FarmerFormState({
    this.isLoading = true,
    this.isBusy = false,
    this.lockUploader = false,
    this.janMandatory = false,
    this.bankLocked = false,
    this.isJanAadharLocked = false,
    this.mpUploaderCode = '',
    this.mpName = '',
    this.mpNameHindi = '',
    this.fatherName = '',
    this.gender = 'M',
    this.age = '',
    this.janAadhar = '',
    this.janVerify = '',
    this.janAcc = '',
    this.janIfsc = '',
    this.janBankName = '',
    this.mobile = '',
    this.address = '',
    this.aadhar = '',
    this.bankName = '',
    this.bankAccount = '',
    this.bankIfsc = '',
    this.inActive = false,
    this.castOptions = const [],
    this.districtOptions = const [],
    this.zoneOptions = const [],
    this.blockOptions = const [],
    this.villageOptions = const [],
    this.panchayatOptions = const [],
    this.samitiOptions = const [],
    this.vidhanOptions = const [],
    this.castCode = '',
    this.districtCode = '',
    this.zoneCode = '',
    this.blockCode = '',
    this.villageCode = '',
    this.panchayatCode = '',
    this.samitiCode = '',
    this.vidhanCode = '',
    this.message,
    this.isError = false,
    this.saved = false,
  });

  final bool isLoading;
  final bool isBusy;
  final bool lockUploader;
  final bool janMandatory;
  final bool bankLocked;
  final bool isJanAadharLocked;
  final String mpUploaderCode;
  final String mpName;
  final String mpNameHindi;
  final String fatherName;
  final String gender;
  final String age;
  final String janAadhar;
  final String janVerify;
  final String janAcc;
  final String janIfsc;
  final String janBankName;
  final String mobile;
  final String address;
  final String aadhar;
  final String bankName;
  final String bankAccount;
  final String bankIfsc;
  final bool inActive;
  final List<MasterOption> castOptions;
  final List<MasterOption> districtOptions;
  final List<MasterOption> zoneOptions;
  final List<MasterOption> blockOptions;
  final List<MasterOption> villageOptions;
  final List<MasterOption> panchayatOptions;
  final List<MasterOption> samitiOptions;
  final List<MasterOption> vidhanOptions;
  final String castCode;
  final String districtCode;
  final String zoneCode;
  final String blockCode;
  final String villageCode;
  final String panchayatCode;
  final String samitiCode;
  final String vidhanCode;
  final String? message;
  final bool isError;
  final bool saved;

  FarmerFormState copyWith({
    bool? isLoading,
    bool? isBusy,
    bool? lockUploader,
    bool? janMandatory,
    bool? bankLocked,
    bool? isJanAadharLocked,
    String? mpUploaderCode,
    String? mpName,
    String? mpNameHindi,
    String? fatherName,
    String? gender,
    String? age,
    String? janAadhar,
    String? janVerify,
    String? janAcc,
    String? janIfsc,
    String? janBankName,
    String? mobile,
    String? address,
    String? aadhar,
    String? bankName,
    String? bankAccount,
    String? bankIfsc,
    bool? inActive,
    List<MasterOption>? castOptions,
    List<MasterOption>? districtOptions,
    List<MasterOption>? zoneOptions,
    List<MasterOption>? blockOptions,
    List<MasterOption>? villageOptions,
    List<MasterOption>? panchayatOptions,
    List<MasterOption>? samitiOptions,
    List<MasterOption>? vidhanOptions,
    String? castCode,
    String? districtCode,
    String? zoneCode,
    String? blockCode,
    String? villageCode,
    String? panchayatCode,
    String? samitiCode,
    String? vidhanCode,
    String? message,
    bool? isError,
    bool? saved,
    bool clearMessage = false,
  }) {
    return FarmerFormState(
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      lockUploader: lockUploader ?? this.lockUploader,
      janMandatory: janMandatory ?? this.janMandatory,
      bankLocked: bankLocked ?? this.bankLocked,
      isJanAadharLocked: isJanAadharLocked ?? this.isJanAadharLocked,
      mpUploaderCode: mpUploaderCode ?? this.mpUploaderCode,
      mpName: mpName ?? this.mpName,
      mpNameHindi: mpNameHindi ?? this.mpNameHindi,
      fatherName: fatherName ?? this.fatherName,
      gender: gender ?? this.gender,
      age: age ?? this.age,
      janAadhar: janAadhar ?? this.janAadhar,
      janVerify: janVerify ?? this.janVerify,
      janAcc: janAcc ?? this.janAcc,
      janIfsc: janIfsc ?? this.janIfsc,
      janBankName: janBankName ?? this.janBankName,
      mobile: mobile ?? this.mobile,
      address: address ?? this.address,
      aadhar: aadhar ?? this.aadhar,
      bankName: bankName ?? this.bankName,
      bankAccount: bankAccount ?? this.bankAccount,
      bankIfsc: bankIfsc ?? this.bankIfsc,
      inActive: inActive ?? this.inActive,
      castOptions: castOptions ?? this.castOptions,
      districtOptions: districtOptions ?? this.districtOptions,
      zoneOptions: zoneOptions ?? this.zoneOptions,
      blockOptions: blockOptions ?? this.blockOptions,
      villageOptions: villageOptions ?? this.villageOptions,
      panchayatOptions: panchayatOptions ?? this.panchayatOptions,
      samitiOptions: samitiOptions ?? this.samitiOptions,
      vidhanOptions: vidhanOptions ?? this.vidhanOptions,
      castCode: castCode ?? this.castCode,
      districtCode: districtCode ?? this.districtCode,
      zoneCode: zoneCode ?? this.zoneCode,
      blockCode: blockCode ?? this.blockCode,
      villageCode: villageCode ?? this.villageCode,
      panchayatCode: panchayatCode ?? this.panchayatCode,
      samitiCode: samitiCode ?? this.samitiCode,
      vidhanCode: vidhanCode ?? this.vidhanCode,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
      saved: saved ?? this.saved,
    );
  }
}

final farmerFormControllerProvider = StateNotifierProvider.autoDispose
    .family<FarmerFormController, FarmerFormState, FarmerFormArgs>((ref, args) {
  return FarmerFormController(ref, args);
});

class FarmerFormController extends StateNotifier<FarmerFormState> {
  FarmerFormController(this._ref, this.args) : super(const FarmerFormState()) {
    load();
  }

  final Ref _ref;
  final FarmerFormArgs args;

  FarmerRegistrationRepository get _repo =>
      _ref.read(farmerRegistrationRepositoryProvider);

  static String _formatJanVerify(String? value) {
    if (value == null || value.trim().isEmpty) return '';
    final trimmed = value.trim().toUpperCase();
    if (trimmed == 'Y' || trimmed == '1' || trimmed == 'YES') return 'Yes';
    if (trimmed == 'N' || trimmed == '0' || trimmed == 'NO') return 'No';
    return value;
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearMessage: true);
    try {
      FarmerDetailItem? detail;
      if (args.isEdit && args.mpCode.isNotEmpty) {
        detail = await _repo.getFarmerDetails(mpCode: args.mpCode);
      }

      final masters = await _repo.loadMasterBundles();
      final flags = await _repo.loadFixedFlags();

      final prefs = _ref.read(prefsServiceProvider);
      final defaultZoneCode = prefs.zoneCode;
      final defaultZoneName = prefs.zoneName;

      String selectedZoneCode = '';
      if (!args.isEdit) {
        if (defaultZoneCode.isNotEmpty || defaultZoneName.isNotEmpty) {
          final matched = masters.zones.where(
            (o) => o.code == defaultZoneCode || o.name == defaultZoneName,
          );
          if (matched.isNotEmpty) {
            selectedZoneCode = matched.first.code ?? defaultZoneCode;
          } else {
            selectedZoneCode = defaultZoneCode;
          }
        }
      }

      state = state.copyWith(
        isLoading: false,
        lockUploader: flags.lockUploader || args.isEdit,
        janMandatory: flags.janMandatory,
        castOptions: masters.cast,
        districtOptions: masters.districts,
        zoneOptions: masters.zones,
        blockOptions: masters.blocks,
        villageOptions: masters.villages,
        panchayatOptions: masters.panchayats,
        samitiOptions: masters.samitis,
        vidhanOptions: masters.vidhans,
        zoneCode: selectedZoneCode.isNotEmpty ? selectedZoneCode : state.zoneCode,
      );

      if (detail != null) {
        final bankLocked = (detail.isDbtDone ?? '').toLowerCase() == 'true';
        final apiVerify = detail.janVerified1 ??
            (detail.janVerified == '1'
                ? 'Y'
                : (detail.janVerified == '0' ? 'N' : ''));
        final rawVerify =
            apiVerify.isNotEmpty ? apiVerify : args.janVerify;
        final formattedVerify = _formatJanVerify(rawVerify);
        final isJanAadharLocked = formattedVerify.toLowerCase() == 'yes';

        final finalAcc = (detail.jaAcc != null && detail.jaAcc!.isNotEmpty)
            ? detail.jaAcc!
            : args.janAcc;
        final finalIfsc = (detail.jaIfsc != null && detail.jaIfsc!.isNotEmpty)
            ? detail.jaIfsc!
            : args.janIfsc;
        final finalBankName =
            (detail.jaBankName != null && detail.jaBankName!.isNotEmpty)
                ? detail.jaBankName!
                : args.janBankName;

        state = state.copyWith(
          mpUploaderCode: detail.mpCodeVlcUploader ?? '',
          mpName: detail.mpName ?? '',
          mpNameHindi: detail.mpNameHindi ?? '',
          fatherName: detail.fatherName ?? '',
          gender: (detail.gender == 'F') ? 'F' : 'M',
          age: detail.age ?? '',
          janAadhar: detail.janAadharNo ?? '',
          janVerify: formattedVerify,
          janAcc: finalAcc,
          janIfsc: finalIfsc,
          janBankName: finalBankName,
          isJanAadharLocked: isJanAadharLocked,
          mobile: detail.telphone ?? '',
          address: detail.add1 ?? '',
          aadhar: detail.aadharNo ?? '',
          bankName: detail.bankName ?? '',
          bankAccount: detail.accountNo ?? '',
          bankIfsc: detail.ifscCode ?? '',
          inActive: detail.inActive == '1',
          bankLocked: bankLocked,
          castCode: detail.castCategoryCode ?? '',
          districtCode: detail.districtCode ?? '',
          zoneCode: detail.zoneCode ?? '',
          blockCode: detail.blockCode ?? '',
          villageCode: detail.revenueVillageCode ?? '',
          panchayatCode: detail.gramPanchayatCode ?? '',
          samitiCode: detail.panchayatSamitiCode ?? '',
          vidhanCode: detail.vidhanSabhaCode ?? '',
        );
      } else if (!args.isEdit) {
        final formattedVerify = _formatJanVerify(args.janVerify);
        final isJanAadharLocked = formattedVerify.toLowerCase() == 'yes';
        state = state.copyWith(
          janVerify: formattedVerify,
          janAcc: args.janAcc,
          janIfsc: args.janIfsc,
          janBankName: args.janBankName,
          isJanAadharLocked: isJanAadharLocked,
        );
      }
    } catch (e) {
      final failure =
          (e is Failure ? e : ErrorHandler.mapExceptionToFailure(e));
      state = state.copyWith(
        isLoading: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  void updateField({
    String? mpUploaderCode,
    String? mpName,
    String? mpNameHindi,
    String? fatherName,
    String? gender,
    String? age,
    String? janAadhar,
    String? janVerify,
    String? janAcc,
    String? janIfsc,
    String? janBankName,
    String? mobile,
    String? address,
    String? aadhar,
    String? bankName,
    String? bankAccount,
    String? bankIfsc,
    bool? inActive,
    String? castCode,
    String? districtCode,
    String? zoneCode,
    String? blockCode,
    String? villageCode,
    String? panchayatCode,
    String? samitiCode,
    String? vidhanCode,
  }) {
    state = state.copyWith(
      mpUploaderCode: mpUploaderCode,
      mpName: mpName,
      mpNameHindi: mpNameHindi,
      fatherName: fatherName,
      gender: gender,
      age: age,
      janAadhar: janAadhar,
      janVerify: janVerify,
      janAcc: janAcc,
      janIfsc: janIfsc,
      janBankName: janBankName,
      mobile: mobile,
      address: address,
      aadhar: aadhar,
      bankName: bankName,
      bankAccount: bankAccount,
      bankIfsc: bankIfsc,
      inActive: inActive,
      castCode: castCode,
      districtCode: districtCode,
      zoneCode: zoneCode,
      blockCode: blockCode,
      villageCode: villageCode,
      panchayatCode: panchayatCode,
      samitiCode: samitiCode,
      vidhanCode: vidhanCode,
      clearMessage: true,
    );
  }

  Future<void> onIfscChanged(String ifsc) async {
    final trimmed = ifsc.trim().toUpperCase();
    state = state.copyWith(bankIfsc: trimmed, clearMessage: true);
    if (trimmed.length != 11) {
      if (trimmed.length < 11) {
        state = state.copyWith(bankName: '');
      }
      return;
    }
    try {
      final bank = await _repo.lookupBankName(ifsc: trimmed);
      if (bank != null && bank.isNotEmpty) {
        state = state.copyWith(bankName: bank);
      } else {
        state = state.copyWith(
          message: 'Unable to fetch bank for IFSC',
          isError: true,
        );
      }
    } catch (e) {
      final failure =
          (e is Failure ? e : ErrorHandler.mapExceptionToFailure(e));
      state = state.copyWith(message: failure.message, isError: true);
    }
  }

  String? _validate() {
    if (state.mpName.trim().isEmpty) return 'Please enter MP name';
    if (state.bankAccount.trim().isEmpty) return 'Please enter bank account';
    if (state.bankIfsc.trim().isEmpty) return 'Please enter IFSC';
    if (state.mobile.trim().isEmpty) return 'Please enter phone number';
    if (state.mobile.trim().length < 10) {
      return 'Please enter a valid phone number';
    }
    if (state.janMandatory && state.janAadhar.trim().isEmpty) {
      return 'Please enter Jan Aadhaar';
    }
    return null;
  }

  Future<({String lat, String lng})> _location() async {
    try {
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return (lat: '', lng: '');
      }
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
        ),
      );
      return (lat: pos.latitude.toString(), lng: pos.longitude.toString());
    } catch (_) {
      return (lat: '', lng: '');
    }
  }

  Future<void> save() async {
    final error = _validate();
    if (error != null) {
      state = state.copyWith(message: error, isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final device =
          await _ref.read(deviceIdentityServiceProvider).getIdentity();
      final loc = await _location();
      final saveError = await _repo.saveMasterData(
        FarmerSaveRequest(
          mpUploaderCode: state.mpUploaderCode.trim(),
          mpName: state.mpName.trim(),
          fatherName: state.fatherName.trim(),
          gender: state.gender,
          address1: state.address.trim(),
          aadharNo: state.aadhar.trim(),
          bankName: state.bankName.trim(),
          bankAcNo: state.bankAccount.trim(),
          bankIfsc: state.bankIfsc.trim(),
          telphone: state.mobile.trim(),
          mpCode: args.isEdit ? args.mpCode : '',
          inActive: state.inActive ? '1' : '0',
          mpNameHindi: state.mpNameHindi.trim(),
          mpJanAadharNo: state.janAadhar.trim(),
          age: state.age.trim(),
          castCategory: state.castCode,
          districtCode: state.districtCode,
          zoneCode: state.zoneCode,
          blockCode: state.blockCode,
          revenueVillageCode: state.villageCode,
          gramPanchayatCode: state.panchayatCode,
          panchayatSamitiCode: state.samitiCode,
          vidhanSabhaCode: state.vidhanCode,
          latitude: loc.lat,
          longitude: loc.lng,
          androidSecureId: device.androidSecureId,
          deviceMfg: device.deviceMfg,
          osVersion: device.osVersion,
        ),
      );
      if (saveError != null) {
        state = state.copyWith(
          isBusy: false,
          message: saveError,
          isError: true,
        );
        return;
      }
      state = state.copyWith(
        isBusy: false,
        saved: true,
        message: 'Data saved successfully',
        isError: false,
      );
    } catch (e) {
      final failure =
          (e is Failure ? e : ErrorHandler.mapExceptionToFailure(e));
      state = state.copyWith(
        isBusy: false,
        message: failure.message,
        isError: true,
      );
    }
  }
}
