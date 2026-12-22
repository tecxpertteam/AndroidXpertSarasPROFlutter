import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class TransporterBillPdfSharer {
  TransporterBillPdfSharer._();

  static Future<void> sharePdf({
    required List<int> bytes,
    String? docCode,
  }) async {
    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final safeDoc = (docCode ?? 'transporter_bill').replaceAll(
      RegExp(r'[^\w\-]+'),
      '_',
    );
    final file = File('${dir.path}/Transporter_Bill_${safeDoc}_$stamp.pdf');
    await file.writeAsBytes(Uint8List.fromList(bytes), flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/pdf')],
        subject: 'Transporter Bill Print',
        text:
            'Transporter Bill${docCode == null || docCode.isEmpty ? '' : ' — $docCode'}',
      ),
    );
  }
}
