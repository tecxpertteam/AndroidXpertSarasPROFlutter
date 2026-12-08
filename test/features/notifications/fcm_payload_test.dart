import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/notifications/data/fcm_payload.dart';

void main() {
  group('FcmPayload.fromMaps', () {
    test('uses data title/msg when no image (native data path)', () {
      final p = FcmPayload.fromMaps(
        data: {'title': 'Alert', 'msg': 'Milk pickup ready'},
      );
      expect(p.title, 'Alert');
      expect(p.body, 'Milk pickup ready');
      expect(p.imageUrl, isNull);
    });

    test('prefers notification title/body when image present', () {
      final p = FcmPayload.fromMaps(
        data: {'image': 'https://example.com/a.png', 'title': 'DataTitle'},
        notificationTitle: 'NotifTitle',
        notificationBody: 'NotifBody',
      );
      expect(p.title, 'NotifTitle');
      expect(p.body, 'NotifBody');
      expect(p.imageUrl, 'https://example.com/a.png');
    });

    test('falls back to default title', () {
      final p = FcmPayload.fromMaps(data: {'msg': 'Only body'});
      expect(p.title, 'Saras Procurement');
      expect(p.body, 'Only body');
    });
  });
}
