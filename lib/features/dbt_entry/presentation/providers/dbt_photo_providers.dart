import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/base_repository.dart';
import '../../data/datasources/dbt_photo_remote_datasource.dart';

final dbtPhotoRemoteDataSourceProvider = Provider<DbtPhotoRemoteDataSource>((
  ref,
) {
  return DbtPhotoRemoteDataSourceImpl(
    client: ref.watch(dioClientProvider),
    prefs: ref.watch(prefsServiceProvider),
  );
});

class DbtPhotoUploader with BaseRepository {
  DbtPhotoUploader(this._remote);

  final DbtPhotoRemoteDataSource _remote;

  /// Upload file + save attachment. Returns error message or null on success.
  Future<String?> uploadPurchaseRegister({
    required File file,
    required String mccCode,
    required String vlcCode,
    required String fromDate,
    required String totalFarmers,
  }) {
    return safeApiCall(() async {
      final fileInfo = await _remote.uploadImageFile(file);
      return _remote.saveAttachment(
        mccCode: mccCode,
        vlcCode: vlcCode,
        fromDate: fromDate,
        totalFarmers: totalFarmers,
        fileInfo: fileInfo,
      );
    });
  }
}

final dbtPhotoUploaderProvider = Provider<DbtPhotoUploader>((ref) {
  return DbtPhotoUploader(ref.watch(dbtPhotoRemoteDataSourceProvider));
});

/// Maps upload exceptions to a user-facing string.
String mapPhotoUploadError(Object e) {
  if (e is Failure) return e.message;
  return ErrorHandler.mapExceptionToFailure(e).message;
}
