import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../data/datasources/verify_aadhaar_remote_datasource.dart';
import '../../data/models/face_rd_models.dart';
import '../../data/repositories/verify_aadhaar_repository_impl.dart';
import '../../domain/aadhaar_validator.dart';
import '../../domain/repositories/verify_aadhaar_repository.dart';
import '../../platform/face_rd_service.dart';

final faceRdServiceProvider = Provider<FaceRdService>((ref) {
  return FaceRdService();
});

final verifyAadhaarRemoteDataSourceProvider =
    Provider<VerifyAadhaarRemoteDataSource>((ref) {
      return VerifyAadhaarRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
      );
    });

final verifyAadhaarRepositoryProvider = Provider<VerifyAadhaarRepository>((
  ref,
) {
  return VerifyAadhaarRepositoryImpl(
    remote: ref.watch(verifyAadhaarRemoteDataSourceProvider),
    faceRd: ref.watch(faceRdServiceProvider),
  );
});

class VerifyAadhaarState {
  const VerifyAadhaarState({
    this.aadhaar = '',
    this.consent = false,
    this.isBusy = false,
    this.message,
    this.isError = false,
  });

  final String aadhaar;
  final bool consent;
  final bool isBusy;
  final String? message;
  final bool isError;

  VerifyAadhaarState copyWith({
    String? aadhaar,
    bool? consent,
    bool? isBusy,
    String? message,
    bool? isError,
    bool clearMessage = false,
  }) {
    return VerifyAadhaarState(
      aadhaar: aadhaar ?? this.aadhaar,
      consent: consent ?? this.consent,
      isBusy: isBusy ?? this.isBusy,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final verifyAadhaarControllerProvider =
    StateNotifierProvider.autoDispose<
      VerifyAadhaarController,
      VerifyAadhaarState
    >((ref) => VerifyAadhaarController(ref));

class VerifyAadhaarController extends StateNotifier<VerifyAadhaarState> {
  VerifyAadhaarController(this._ref) : super(const VerifyAadhaarState());

  final Ref _ref;

  VerifyAadhaarRepository get _repo =>
      _ref.read(verifyAadhaarRepositoryProvider);

  void setAadhaar(String value) {
    state = state.copyWith(aadhaar: value.trim(), clearMessage: true);
  }

  void setConsent(bool value) {
    state = state.copyWith(consent: value, clearMessage: true);
  }

  Future<void> submit() async {
    final uid = state.aadhaar.trim();
    if (uid.isEmpty) {
      state = state.copyWith(
        message: 'Please enter Aadhaar Number',
        isError: true,
      );
      return;
    }
    if (!state.consent) {
      state = state.copyWith(
        message:
            'Please provide your consent for Aadhaar Based Authentication to proceed',
        isError: true,
      );
      return;
    }
    if (!AadhaarValidator.validate(uid)) {
      state = state.copyWith(
        message: 'Please enter a valid Aadhaar Number',
        isError: true,
      );
      return;
    }

    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final xml = await _repo.captureFacePidData();
      final capture = FaceRdCaptureResult.parse(xml);
      final response = await _repo.verifyAadhaar(uid: uid, capture: capture);
      final msg = response.message.trim().isNotEmpty
          ? response.message.trim()
          : (response.error.trim().isNotEmpty
                ? response.error.trim()
                : 'Aadhaar verification completed');
      state = state.copyWith(
        isBusy: false,
        message: msg,
        isError:
            response.error.trim().isNotEmpty && response.message.trim().isEmpty,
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
}
