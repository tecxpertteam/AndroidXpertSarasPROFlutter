import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class DcsSaleBillPdfSharer {
  DcsSaleBillPdfSharer._();

  static Future<void> sharePdf({
    required List<int> bytes,
    String? documentCode,
  }) async {
    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final safeDoc = (documentCode ?? 'bill').replaceAll(
      RegExp(r'[^\w\-]+'),
      '_',
    );
    final file = File('${dir.path}/DCS_Sale_Bill_${safeDoc}_$stamp.pdf');
    await file.writeAsBytes(Uint8List.fromList(bytes), flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/pdf')],
        subject: 'DCS Sale Bill Print',
        text: documentCode == null || documentCode.isEmpty
            ? 'DCS Sale Bill'
            : 'DCS Sale Bill — $documentCode',
      ),
    );
  }
}
