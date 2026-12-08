import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/repositories/verify_aadhaar_repository.dart';
import '../../platform/face_rd_service.dart';
import '../datasources/verify_aadhaar_remote_datasource.dart';
import '../models/face_rd_models.dart';

class VerifyAadhaarRepositoryImpl implements VerifyAadhaarRepository {
  VerifyAadhaarRepositoryImpl({
    required VerifyAadhaarRemoteDataSource remote,
    required FaceRdService faceRd,
  }) : _remote = remote,
       _faceRd = faceRd;

  final VerifyAadhaarRemoteDataSource _remote;
  final FaceRdService _faceRd;

  @override
  Future<String> captureFacePidData() async {
    try {
      return await _faceRd.captureFace();
    } catch (e) {
      final failure = ErrorHandler.mapExceptionToFailure(e);
      throw ServerException(message: failure.message);
    }
  }

  @override
  Future<AadhaarAuthResponse> verifyAadhaar({
    required String uid,
    required FaceRdCaptureResult capture,
  }) async {
    try {
      return await _remote.verifyAadhaar(uid: uid, capture: capture);
    } on Failure {
      rethrow;
    } catch (e) {
      throw ErrorHandler.mapExceptionToFailure(e);
    }
  }
}
