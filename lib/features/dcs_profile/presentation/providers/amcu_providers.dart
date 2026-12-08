import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../data/models/dcs_profile_models.dart';
import '../../domain/repositories/dcs_profile_repository.dart';
import 'amcu_form_args.dart';
import 'dcs_profile_providers.dart';

class AmcuFormState {
  const AmcuFormState({
    this.isLoading = true,
    this.isBusy = false,
    this.amcuBrands = const [],
    this.weighingBrands = const [],
    this.isAmcu = '',
    this.amcuBrand = '',
    this.amcuSerial = '',
    this.amcuFileInfo = '',
    this.amcuExtra1 = '',
    this.amcuExtra2 = '',
    this.amcuExtra3 = '',
    this.amcuPhotoBytes,
    this.isWeighing = '',
    this.weighingBrand = '',
    this.weighingSerial = '',
    this.weighingFileInfo = '',
    this.weighingExtra1 = '',
    this.weighingExtra2 = '',
    this.weighingExtra3 = '',
    this.weighingPhotoBytes,
    this.heading1,
    this.heading2,
    this.heading3,
    this.latitude = '0',
    this.longitude = '0',
    this.message,
    this.isError = false,
    this.saved = false,
  });

  final bool isLoading;
  final bool isBusy;
  final List<AmcuBrandItem> amcuBrands;
  final List<AmcuBrandItem> weighingBrands;
  final String isAmcu;
  final String amcuBrand;
  final String amcuSerial;
  final String amcuFileInfo;
  final String amcuExtra1;
  final String amcuExtra2;
  final String amcuExtra3;
  final Uint8List? amcuPhotoBytes;
  final String isWeighing;
  final String weighingBrand;
  final String weighingSerial;
  final String weighingFileInfo;
  final String weighingExtra1;
  final String weighingExtra2;
  final String weighingExtra3;
  final Uint8List? weighingPhotoBytes;
  final String? heading1;
  final String? heading2;
  final String? heading3;
  final String latitude;
  final String longitude;
  final String? message;
  final bool isError;
  final bool saved;

  AmcuFormState copyWith({
    bool? isLoading,
    bool? isBusy,
    List<AmcuBrandItem>? amcuBrands,
    List<AmcuBrandItem>? weighingBrands,
    String? isAmcu,
    String? amcuBrand,
    String? amcuSerial,
    String? amcuFileInfo,
    String? amcuExtra1,
    String? amcuExtra2,
    String? amcuExtra3,
    Uint8List? amcuPhotoBytes,
    String? isWeighing,
    String? weighingBrand,
    String? weighingSerial,
    String? weighingFileInfo,
    String? weighingExtra1,
    String? weighingExtra2,
    String? weighingExtra3,
    Uint8List? weighingPhotoBytes,
    String? heading1,
    String? heading2,
    String? heading3,
    String? latitude,
    String? longitude,
    String? message,
    bool? isError,
    bool? saved,
    bool clearMessage = false,
    bool clearAmcuPhoto = false,
    bool clearWeighingPhoto = false,
  }) {
    return AmcuFormState(
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      amcuBrands: amcuBrands ?? this.amcuBrands,
      weighingBrands: weighingBrands ?? this.weighingBrands,
      isAmcu: isAmcu ?? this.isAmcu,
      amcuBrand: amcuBrand ?? this.amcuBrand,
      amcuSerial: amcuSerial ?? this.amcuSerial,
      amcuFileInfo: amcuFileInfo ?? this.amcuFileInfo,
      amcuExtra1: amcuExtra1 ?? this.amcuExtra1,
      amcuExtra2: amcuExtra2 ?? this.amcuExtra2,
      amcuExtra3: amcuExtra3 ?? this.amcuExtra3,
      amcuPhotoBytes: clearAmcuPhoto
          ? null
          : (amcuPhotoBytes ?? this.amcuPhotoBytes),
      isWeighing: isWeighing ?? this.isWeighing,
      weighingBrand: weighingBrand ?? this.weighingBrand,
      weighingSerial: weighingSerial ?? this.weighingSerial,
      weighingFileInfo: weighingFileInfo ?? this.weighingFileInfo,
      weighingExtra1: weighingExtra1 ?? this.weighingExtra1,
      weighingExtra2: weighingExtra2 ?? this.weighingExtra2,
      weighingExtra3: weighingExtra3 ?? this.weighingExtra3,
      weighingPhotoBytes: clearWeighingPhoto
          ? null
          : (weighingPhotoBytes ?? this.weighingPhotoBytes),
      heading1: heading1 ?? this.heading1,
      heading2: heading2 ?? this.heading2,
      heading3: heading3 ?? this.heading3,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
      saved: saved ?? this.saved,
    );
  }
}

final amcuFormControllerProvider = StateNotifierProvider.autoDispose
    .family<AmcuFormController, AmcuFormState, AmcuFormArgs>((ref, args) {
      return AmcuFormController(ref, args);
    });

class AmcuFormController extends StateNotifier<AmcuFormState> {
  AmcuFormController(this._ref, this.args)
    : super(
        AmcuFormState(
          isAmcu: args.isAmcu,
          amcuBrand: args.amcuBrand,
          amcuSerial: args.amcuSerial,
          amcuFileInfo: args.amcuFileInfo,
          amcuExtra1: args.amcuExtra1,
          amcuExtra2: args.amcuExtra2,
          amcuExtra3: args.amcuExtra3,
          isWeighing: args.isWeighing,
          weighingBrand: args.weighingBrand,
          weighingSerial: args.weighingSerial,
          weighingFileInfo: args.weighingFileInfo,
          weighingExtra1: args.weighingExtra1,
          weighingExtra2: args.weighingExtra2,
          weighingExtra3: args.weighingExtra3,
        ),
      ) {
    _init();
  }

  final Ref _ref;
  final AmcuFormArgs args;
  final _picker = ImagePicker();

  DcsProfileRepository get _repo => _ref.read(dcsProfileRepositoryProvider);

  Future<void> _init() async {
    state = state.copyWith(isLoading: true, clearMessage: true);
    try {
      final amcuBrands = await _repo.getAmcuBrands();
      final weighingBrands = await _repo.getWeighingBrands();
      String? h1;
      String? h2;
      String? h3;
      try {
        final headings = await _repo.getAmcuHeadings();
        h1 = headings.$1;
        h2 = headings.$2;
        h3 = headings.$3;
      } catch (_) {}

      Uint8List? amcuPhoto;
      Uint8List? weighingPhoto;
      try {
        amcuPhoto = await _repo.downloadPhoto(state.amcuFileInfo);
      } catch (_) {}
      try {
        weighingPhoto = await _repo.downloadPhoto(state.weighingFileInfo);
      } catch (_) {}

      state = state.copyWith(
        isLoading: false,
        amcuBrands: amcuBrands,
        weighingBrands: weighingBrands,
        heading1: h1,
        heading2: h2,
        heading3: h3,
        amcuPhotoBytes: amcuPhoto,
        weighingPhotoBytes: weighingPhoto,
        clearAmcuPhoto: amcuPhoto == null,
        clearWeighingPhoto: weighingPhoto == null,
      );
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  void setIsAmcu(String value) {
    if (value == '0') {
      state = state.copyWith(
        isAmcu: '0',
        amcuBrand: '',
        amcuSerial: '',
        amcuFileInfo: '',
        amcuExtra1: '',
        amcuExtra2: '',
        amcuExtra3: '',
        clearAmcuPhoto: true,
      );
    } else {
      state = state.copyWith(isAmcu: value);
    }
  }

  void setIsWeighing(String value) {
    if (value == '0') {
      state = state.copyWith(
        isWeighing: '0',
        weighingBrand: '',
        weighingSerial: '',
        weighingFileInfo: '',
        weighingExtra1: '',
        weighingExtra2: '',
        weighingExtra3: '',
        clearWeighingPhoto: true,
      );
    } else {
      state = state.copyWith(isWeighing: value);
    }
  }

  void setAmcuBrand(String? value) =>
      state = state.copyWith(amcuBrand: value ?? '');
  void setAmcuSerial(String value) => state = state.copyWith(amcuSerial: value);
  void setAmcuExtra1(String value) => state = state.copyWith(amcuExtra1: value);
  void setAmcuExtra2(String value) => state = state.copyWith(amcuExtra2: value);
  void setAmcuExtra3(String value) => state = state.copyWith(amcuExtra3: value);

  void setWeighingBrand(String? value) =>
      state = state.copyWith(weighingBrand: value ?? '');
  void setWeighingSerial(String value) =>
      state = state.copyWith(weighingSerial: value);
  void setWeighingExtra1(String value) =>
      state = state.copyWith(weighingExtra1: value);
  void setWeighingExtra2(String value) =>
      state = state.copyWith(weighingExtra2: value);
  void setWeighingExtra3(String value) =>
      state = state.copyWith(weighingExtra3: value);

  Future<void> captureAmcuPhoto() => _capturePhoto(isAmcu: true);
  Future<void> captureWeighingPhoto() => _capturePhoto(isAmcu: false);

  Future<void> _capturePhoto({required bool isAmcu}) async {
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final position = await _currentPosition();
      final picked = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );
      if (picked == null) {
        state = state.copyWith(isBusy: false);
        return;
      }
      final fileInfo = await _repo.uploadAmcuImage(File(picked.path));
      final bytes = await File(picked.path).readAsBytes();
      if (isAmcu) {
        state = state.copyWith(
          isBusy: false,
          amcuFileInfo: fileInfo,
          amcuPhotoBytes: Uint8List.fromList(bytes),
          latitude: position.latitude.toString(),
          longitude: position.longitude.toString(),
        );
      } else {
        state = state.copyWith(
          isBusy: false,
          weighingFileInfo: fileInfo,
          weighingPhotoBytes: Uint8List.fromList(bytes),
          latitude: position.latitude.toString(),
          longitude: position.longitude.toString(),
        );
      }
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  String? validate() {
    if (state.isAmcu != '0' && state.isAmcu != '1') {
      return 'Please select Milk Analyzer availability';
    }
    if (state.isWeighing != '0' && state.isWeighing != '1') {
      return 'Please select Weighing Machine availability';
    }
    if (state.isAmcu == '1') {
      if (state.amcuBrand.trim().isEmpty) {
        return 'Select Milk Analyzer brand';
      }
      if (state.amcuSerial.trim().isEmpty) {
        return 'Enter Milk Analyzer serial number';
      }
      if (state.amcuFileInfo.trim().isEmpty) {
        return 'Upload Milk Analyzer image';
      }
    }
    if (state.isWeighing == '1') {
      if (state.weighingBrand.trim().isEmpty) {
        return 'Select Weighing Machine brand';
      }
      if (state.weighingSerial.trim().isEmpty) {
        return 'Enter Weighing serial number';
      }
      if (state.weighingFileInfo.trim().isEmpty) {
        return 'Upload Weighing Machine image';
      }
    }
    return null;
  }

  Future<void> submit() async {
    final error = validate();
    if (error != null) {
      state = state.copyWith(message: error, isError: true);
      return;
    }

    final amcuOff = state.isAmcu == '0';
    final weighingOff = state.isWeighing == '0';
    final payload = <String, dynamic>{
      'IsAMCU': state.isAmcu,
      'BrandName': amcuOff ? '' : state.amcuBrand.trim(),
      'SerialNo': amcuOff ? '' : state.amcuSerial.trim(),
      'AMCU_FILE_INFO': amcuOff ? '' : state.amcuFileInfo.trim(),
      'AMCU_FILE_Latitude': state.latitude,
      'AMCU_FILE_Longitude': state.longitude,
      'AMCU_Extra_1': amcuOff ? '' : state.amcuExtra1.trim(),
      'AMCU_Extra_2': amcuOff ? '' : state.amcuExtra2.trim(),
      'AMCU_Extra_3': amcuOff ? '' : state.amcuExtra3.trim(),
      'IsWeighing': state.isWeighing,
      'Weighing_BrandName': weighingOff ? '' : state.weighingBrand.trim(),
      'Weighing_SerialNo': weighingOff ? '' : state.weighingSerial.trim(),
      'Weighing_FILE_INFO': weighingOff ? '' : state.weighingFileInfo.trim(),
      'Weighing_FILE_Latitude': state.latitude,
      'Weighing_FILE_Longitude': state.longitude,
      'Weighing_Extra_1': weighingOff ? '' : state.weighingExtra1.trim(),
      'Weighing_Extra_2': weighingOff ? '' : state.weighingExtra2.trim(),
      'Weighing_Extra_3': weighingOff ? '' : state.weighingExtra3.trim(),
    };

    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      await _repo.saveAmcuDetails(
        vlcUploaderCode: args.vlcCode,
        jsonData: payload,
      );
      state = state.copyWith(
        isBusy: false,
        saved: true,
        message: 'AMCU_DETAILS_UPDATED',
        isError: false,
      );
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  Future<Position> _currentPosition() async {
    final enabled = await Geolocator.isLocationServiceEnabled();
    if (!enabled) {
      throw const ServerException(message: 'Please enable location services');
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw const ServerException(message: 'Location permission required');
    }
    return Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );
  }
}
