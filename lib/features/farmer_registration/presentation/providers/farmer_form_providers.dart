import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../data/models/farmer_registration_models.dart';
import '../../domain/repositories/farmer_registration_repository.dart';
import 'farmer_list_providers.dart';

class FarmerFormArgs {
  const FarmerFormArgs({required this.isFrom, this.mpCode = ''});

  /// Native: `plus` = create, `click` = edit.
  final String isFrom;
  final String mpCode;

  bool get isEdit => isFrom == 'click';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FarmerFormArgs &&
          isFrom == other.isFrom &&
          mpCode == other.mpCode;

  @override
  int get hashCode => Object.hash(isFrom, mpCode);
}

class FarmerFormState {
  const FarmerFormState({
    this.isLoading = true,
    this.isBusy = false,
    this.lockUploader = false,
    this.janMandatory = false,
    this.bankLocked = false,
    this.mpUploaderCode = '',
    this.mpName = '',
    this.mpNameHindi = '',
    this.fatherName = '',
    this.gender = 'M',
    this.age = '',
    this.janAadhar = '',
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
  final String mpUploaderCode;
  final String mpName;
  final String mpNameHindi;
  final String fatherName;
  final String gender;
  final String age;
  final String janAadhar;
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
    String? mpUploaderCode,
    String? mpName,
    String? mpNameHindi,
    String? fatherName,
    String? gender,
    String? age,
    String? janAadhar,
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
      mpUploaderCode: mpUploaderCode ?? this.mpUploaderCode,
      mpName: mpName ?? this.mpName,
      mpNameHindi: mpNameHindi ?? this.mpNameHindi,
      fatherName: fatherName ?? this.fatherName,
      gender: gender ?? this.gender,
      age: age ?? this.age,
      janAadhar: janAadhar ?? this.janAadhar,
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

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearMessage: true);
    try {
      FarmerDetailItem? detail;
      if (args.isEdit && args.mpCode.isNotEmpty) {
        detail = await _repo.getFarmerDetails(mpCode: args.mpCode);
      }

      final masters = await _repo.loadMasterBundles();
      final flags = await _repo.loadFixedFlags();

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
      );

      if (detail != null) {
        final bankLocked = (detail.isDbtDone ?? '').toLowerCase() == 'true';
        state = state.copyWith(
          mpUploaderCode: detail.mpCodeVlcUploader ?? '',
          mpName: detail.mpName ?? '',
          mpNameHindi: detail.mpNameHindi ?? '',
          fatherName: detail.fatherName ?? '',
          gender: (detail.gender == 'F') ? 'F' : 'M',
          age: detail.age ?? '',
          janAadhar: detail.janAadharNo ?? '',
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
      }
    } catch (e) {
      final failure = (e is Failure
          ? e
          : ErrorHandler.mapExceptionToFailure(e));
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
      final failure = (e is Failure
          ? e
          : ErrorHandler.mapExceptionToFailure(e));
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
      final device = await _ref
          .read(deviceIdentityServiceProvider)
          .getIdentity();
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
      final failure = (e is Failure
          ? e
          : ErrorHandler.mapExceptionToFailure(e));
      state = state.copyWith(
        isBusy: false,
        message: failure.message,
        isError: true,
      );
    }
  }
}
