import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:image/image.dart' as img;

import 'upload_file_name.dart';

/// Names and compression used by native [ImageCompressor] and
/// `NewCameraActivity` (`yy-MM-dd-HH-mm-ss-SSS.jpg`).
class NativePhotoUpload {
  NativePhotoUpload._();

  /// DCS profile and AMCU: compress to 1024-style sample and <= [maxSizeKb],
  /// then send `compressed_*.jpg` as the file and `overlay_*.jpg` as `data`.
  static Future<FormData> dcsFormData(File file, {int maxSizeKb = 800}) async {
    final stamp = _stamp();
    final fileName = serverUploadFileName('compressed_$stamp.jpg');
    final dataName = serverUploadFileName('overlay_$stamp.jpg');
    final bytes = await _compress(file, maxSizeKb: maxSizeKb);
    return _form(bytes: bytes, fileName: fileName, dataName: dataName);
  }

  /// DBT / purchase register: native uploads the camera file unchanged, with
  /// the short timestamp name in both the file part and `data`.
  static Future<FormData> namedFormData(File file) async {
    final name = serverUploadFileName('${_stamp()}.jpg');
    return _form(
      bytes: await file.readAsBytes(),
      fileName: name,
      dataName: name,
    );
  }

  static FormData _form({
    required List<int> bytes,
    required String fileName,
    required String dataName,
  }) {
    final partType = DioMediaType('multipart', 'form-data');
    return FormData.fromMap({
      'file': MultipartFile.fromBytes(
        bytes,
        filename: fileName,
        contentType: partType,
      ),
      'data': MultipartFile.fromString(dataName, contentType: partType),
    });
  }

  static Future<Uint8List> _compress(
    File file, {
    required int maxSizeKb,
  }) async {
    final original = await file.readAsBytes();
    final decoded = img.decodeImage(original);
    if (decoded == null) return original;

    final oriented = img.bakeOrientation(decoded);
    final sample = _sampleSize(oriented.width, oriented.height, 1024, 1024);
    final bitmap = sample <= 1
        ? oriented
        : img.copyResize(
            oriented,
            width: oriented.width ~/ sample,
            height: oriented.height ~/ sample,
            interpolation: img.Interpolation.linear,
          );

    var quality = 90;
    var encoded = img.encodeJpg(bitmap, quality: quality);
    while (encoded.length > maxSizeKb * 1024 && quality > 30) {
      quality -= 10;
      encoded = img.encodeJpg(bitmap, quality: quality);
    }
    return encoded;
  }

  /// Same power-of-two sample as Android `BitmapFactory.calculateInSampleSize`.
  static int _sampleSize(int width, int height, int reqWidth, int reqHeight) {
    var sample = 1;
    if (height > reqHeight || width > reqWidth) {
      final halfHeight = height ~/ 2;
      final halfWidth = width ~/ 2;
      while (halfHeight / sample >= reqHeight &&
          halfWidth / sample >= reqWidth) {
        sample *= 2;
      }
    }
    return sample;
  }

  static String _stamp([DateTime? now]) {
    final time = now ?? DateTime.now();
    String two(int value) => value.toString().padLeft(2, '0');
    final year = (time.year % 100).toString().padLeft(2, '0');
    final millis = time.millisecond.toString().padLeft(3, '0');
    return '$year-${two(time.month)}-${two(time.day)}-'
        '${two(time.hour)}-${two(time.minute)}-${two(time.second)}-$millis';
  }
}
