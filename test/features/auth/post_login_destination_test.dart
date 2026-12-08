import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/core/constants/app_constants.dart';
import 'package:saras_pro/features/auth/domain/entities/login_session.dart';

void main() {
  group('postLoginDestinationFor', () {
    test('dashboard types V/A/M/F/B route to dashboard', () {
      for (final type in AppConstants.dashboardUserTypes) {
        expect(
          postLoginDestinationFor(type),
          PostLoginDestination.dashboard,
          reason: 'type $type',
        );
      }
    });

    test('type R routes to RP VLC list', () {
      expect(
        postLoginDestinationFor(AppConstants.rpUserType),
        PostLoginDestination.rpList,
      );
    });

    test('type Z routes to zone report', () {
      expect(
        postLoginDestinationFor(AppConstants.zoneUserType),
        PostLoginDestination.zoneReport,
      );
    });

    test('unknown type is unsupported', () {
      expect(
        postLoginDestinationFor('X'),
        PostLoginDestination.unsupported,
      );
      expect(
        postLoginDestinationFor(''),
        PostLoginDestination.unsupported,
      );
    });
  });
}
