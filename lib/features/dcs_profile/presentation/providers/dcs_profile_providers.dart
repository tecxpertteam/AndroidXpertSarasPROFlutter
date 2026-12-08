import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/constants/storage_keys.dart';
import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../data/datasources/dcs_profile_remote_datasource.dart';
import '../../data/models/dcs_profile_models.dart';
import '../../data/repositories/dcs_profile_repository_impl.dart';
import '../../domain/repositories/dcs_profile_repository.dart';

final dcsProfileRemoteDataSourceProvider = Provider<DcsProfileRemoteDataSource>(
  (ref) {
    return DcsProfileRemoteDataSourceImpl(
      client: ref.watch(dioClientProvider),
      prefs: ref.watch(prefsServiceProvider),
    );
  },
);

final dcsProfileRepositoryProvider = Provider<DcsProfileRepository>((ref) {
  return DcsProfileRepositoryImpl(
    ref.watch(dcsProfileRemoteDataSourceProvider),
  );
});

class DcsProfileState {
  const DcsProfileState({
    this.isLoading = true,
    this.isBusy = false,
    this.profile,
    this.photoBytes,
    this.message,
    this.isError = false,
  });

  final bool isLoading;
  final bool isBusy;
  final DcsProfileDetail? profile;
  final Uint8List? photoBytes;
  final String? message;
  final bool isError;

  DcsProfileState copyWith({
    bool? isLoading,
    bool? isBusy,
    DcsProfileDetail? profile,
    Uint8List? photoBytes,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearPhoto = false,
    bool clearProfile = false,
  }) {
    return DcsProfileState(
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      profile: clearProfile ? null : (profile ?? this.profile),
      photoBytes: clearPhoto ? null : (photoBytes ?? this.photoBytes),
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final dcsProfileControllerProvider = StateNotifierProvider.autoDispose
    .family<DcsProfileController, DcsProfileState, String?>((ref, vlcCode) {
      return DcsProfileController(ref, vlcCode);
    });

class DcsProfileController extends StateNotifier<DcsProfileState> {
  DcsProfileController(this._ref, this._vlcOverride)
    : super(const DcsProfileState()) {
    load();
  }

  final Ref _ref;
  final String? _vlcOverride;
  final _picker = ImagePicker();

  DcsProfileRepository get _repo => _ref.read(dcsProfileRepositoryProvider);

  String get _vlcUploaderCode {
    final override = _vlcOverride?.trim() ?? '';
    if (override.isNotEmpty) return override;
    return _ref
        .read(prefsServiceProvider)
        .getString(StorageKeys.prefVlcCodeUploader);
  }

  Future<void> load() async {
    final code = _vlcUploaderCode;
    if (code.isEmpty) {
      state = state.copyWith(
        isLoading: false,
        message: 'VLC code not available',
        isError: true,
        clearProfile: true,
        clearPhoto: true,
      );
      return;
    }
    state = state.copyWith(isLoading: true, clearMessage: true);
    try {
      final profile = await _repo.getProfile(vlcUploaderCode: code);
      Uint8List? photo;
      try {
        photo = await _repo.downloadPhoto(profile.fileInfo);
      } catch (_) {
        photo = null;
      }
      state = state.copyWith(
        isLoading: false,
        profile: profile,
        photoBytes: photo,
        clearPhoto: photo == null,
      );
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        clearProfile: true,
        clearPhoto: true,
        message: failure.message,
        isError: true,
      );
    }
  }

  Future<void> pickAndUploadPhoto() async {
    final code = _vlcUploaderCode;
    if (code.isEmpty) {
      state = state.copyWith(message: 'VLC code not available', isError: true);
      return;
    }
    final picked = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );
    if (picked == null) return;

    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final position = await _currentPosition();
      await _repo.uploadVendorPhoto(
        vlcUploaderCode: code,
        imageFile: File(picked.path),
        latitude: position.latitude.toString(),
        longitude: position.longitude.toString(),
      );
      state = state.copyWith(
        isBusy: false,
        message: 'PROFILE_PHOTO_UPDATED',
        isError: false,
      );
      await load();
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
