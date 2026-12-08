import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class NotificationAttachmentSharer {
  NotificationAttachmentSharer._();

  static Future<void> share({
    required List<int> bytes,
    required String fileName,
  }) async {
    final dir = await getTemporaryDirectory();
    final safe = fileName.replaceAll(RegExp(r'[^\w\-.\s]+'), '_');
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final file = File(
      '${dir.path}/${safe.isEmpty ? 'attachment' : safe}_$stamp',
    );
    await file.writeAsBytes(Uint8List.fromList(bytes), flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path)],
        subject: 'Notification attachment',
        text: fileName,
      ),
    );
  }
}
