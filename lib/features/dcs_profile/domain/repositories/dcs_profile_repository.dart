import 'dart:io';
import 'dart:typed_data';

import '../../data/models/dcs_profile_models.dart';

abstract class DcsProfileRepository {
  Future<DcsProfileDetail> getProfile({required String vlcUploaderCode});

  Future<Uint8List?> downloadPhoto(String? fileInfo);

  Future<void> uploadVendorPhoto({
    required String vlcUploaderCode,
    required File imageFile,
    required String latitude,
    required String longitude,
  });

  Future<List<AmcuBrandItem>> getAmcuBrands();

  Future<List<AmcuBrandItem>> getWeighingBrands();

  Future<(String?, String?, String?)> getAmcuHeadings();

  Future<String> uploadAmcuImage(File imageFile);

  Future<void> saveAmcuDetails({
    required String vlcUploaderCode,
    required Map<String, dynamic> jsonData,
  });
}
