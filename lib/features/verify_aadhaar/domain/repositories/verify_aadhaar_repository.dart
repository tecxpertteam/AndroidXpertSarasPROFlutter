import '../../data/models/face_rd_models.dart';

abstract class VerifyAadhaarRepository {
  Future<String> captureFacePidData();

  Future<AadhaarAuthResponse> verifyAadhaar({
    required String uid,
    required FaceRdCaptureResult capture,
  });
}
