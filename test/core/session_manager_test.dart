import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/core/services/session_manager.dart';

void main() {
  group('SessionManager.isSessionExpiredMessage', () {
    test('matches native case-insensitive Session Expired', () {
      expect(SessionManager.isSessionExpiredMessage('Session Expired'), isTrue);
      expect(SessionManager.isSessionExpiredMessage('session expired'), isTrue);
      expect(SessionManager.isSessionExpiredMessage(' SESSION EXPIRED '), isTrue);
    });

    test('rejects other messages', () {
      expect(SessionManager.isSessionExpiredMessage(null), isFalse);
      expect(SessionManager.isSessionExpiredMessage(''), isFalse);
      expect(SessionManager.isSessionExpiredMessage('Error'), isFalse);
      expect(SessionManager.isSessionExpiredMessage('Session'), isFalse);
    });
  });
}
