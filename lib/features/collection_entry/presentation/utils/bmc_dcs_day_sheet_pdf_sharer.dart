import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class BmcDcsDaySheetPdfSharer {
  BmcDcsDaySheetPdfSharer._();

  static Future<void> sharePdf({
    required Uint8List bytes,
    String? fileName,
  }) async {
    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final base = (fileName == null || fileName.trim().isEmpty)
        ? 'Saras_Pdf$stamp'
        : fileName.trim().replaceAll(RegExp(r'[^\w\-]+'), '_');
    final file = File('${dir.path}/$base.pdf');
    await file.writeAsBytes(bytes, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/pdf')],
        subject: 'BMC Dispatch Voucher',
        text: base,
      ),
    );
  }
}
