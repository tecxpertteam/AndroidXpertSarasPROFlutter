import 'dart:io';
import 'dart:typed_data';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/dcs_profile_repository.dart';
import '../datasources/dcs_profile_remote_datasource.dart';
import '../models/dcs_profile_models.dart';

class DcsProfileRepositoryImpl
    with BaseRepository
    implements DcsProfileRepository {
  DcsProfileRepositoryImpl(this._remote);

  final DcsProfileRemoteDataSource _remote;

  @override
  Future<DcsProfileDetail> getProfile({required String vlcUploaderCode}) {
    return safeApiCall(() async {
      final response = await _remote.getProfile(
        vlcUploaderCode: vlcUploaderCode,
      );
      final items = response.data;
      if (items == null || items.isEmpty) {
        final err = response.error?.trim();
        throw ServerException(
          message: (err != null && err.isNotEmpty)
              ? err
              : 'Unable to load DCS profile',
        );
      }
      final first = items.first;
      if ((first.result ?? '').toLowerCase() != 'true') {
        throw const ServerException(message: 'Unable to load DCS profile');
      }
      return first;
    });
  }

  @override
  Future<Uint8List?> downloadPhoto(String? fileInfo) {
    return safeApiCall(() async {
      final name = fileInfo?.trim() ?? '';
      if (name.isEmpty) return null;
      final bytes = await _remote.downloadImage(name);
      return Uint8List.fromList(bytes);
    });
  }

  @override
  Future<void> uploadVendorPhoto({
    required String vlcUploaderCode,
    required File imageFile,
    required String latitude,
    required String longitude,
  }) {
    return safeApiCall(() async {
      final fileInfo = await _remote.uploadImageFile(imageFile);
      final response = await _remote.updateVendorImage(
        vlcUploaderCode: vlcUploaderCode,
        latitude: latitude,
        longitude: longitude,
        fileInfo: fileInfo,
      );
      final item = response.loving?.firstOrNull ?? response.rows?.firstOrNull;
      if ((item?.result ?? '').toLowerCase() != 'true') {
        throw ServerException(
          message: item?.responseCode?.isNotEmpty == true
              ? item!.responseCode!
              : 'Unable to update profile photo',
        );
      }
    });
  }

  @override
  Future<List<AmcuBrandItem>> getAmcuBrands() {
    return safeApiCall(() => _remote.getAmcuBrands());
  }

  @override
  Future<List<AmcuBrandItem>> getWeighingBrands() {
    return safeApiCall(() => _remote.getWeighingBrands());
  }

  @override
  Future<(String?, String?, String?)> getAmcuHeadings() {
    return safeApiCall(() async {
      final h1 = await _remote.getAmcuHeading('AMCU Details Heading 1');
      final h2 = await _remote.getAmcuHeading('AMCU Details Heading 2');
      final h3 = await _remote.getAmcuHeading('AMCU Details Heading 3');
      return (h1, h2, h3);
    });
  }

  @override
  Future<String> uploadAmcuImage(File imageFile) {
    return safeApiCall(() => _remote.uploadImageFile(imageFile));
  }

  @override
  Future<void> saveAmcuDetails({
    required String vlcUploaderCode,
    required Map<String, dynamic> jsonData,
  }) {
    return safeApiCall(() async {
      final response = await _remote.updateAmcuData(
        vlcUploaderCode: vlcUploaderCode,
        jsonData: jsonData,
      );
      final item = response.loving?.firstOrNull ?? response.rows?.firstOrNull;
      if ((item?.result ?? '').toLowerCase() != 'true') {
        throw ServerException(
          message: item?.responseCode?.isNotEmpty == true
              ? item!.responseCode!
              : 'Unable to update AMCU details',
        );
      }
    });
  }
}
