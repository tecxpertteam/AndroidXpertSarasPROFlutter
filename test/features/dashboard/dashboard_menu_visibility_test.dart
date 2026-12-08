import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/dashboard/domain/dashboard_menu_visibility.dart';
import 'package:saras_pro/features/dashboard/domain/entities/dashboard_menu_item.dart';

import '../../helpers/test_prefs.dart';

void main() {
  group('DashboardMenuVisibility tabs', () {
    test('type B is report-only', () async {
      final prefs = await prefsForUserType('B');
      final v = DashboardMenuVisibility(prefs);
      expect(v.visibleTabs(), [DashboardTab.report]);
    });

    test('type F is entry + report', () async {
      final prefs = await prefsForUserType('F');
      final v = DashboardMenuVisibility(prefs);
      expect(v.visibleTabs(), [DashboardTab.entry, DashboardTab.report]);
    });

    test('type V has all three tabs', () async {
      final prefs = await prefsForUserType('V');
      final v = DashboardMenuVisibility(prefs);
      expect(
        v.visibleTabs(),
        [DashboardTab.entry, DashboardTab.report, DashboardTab.masters],
      );
    });
  });

  group('DashboardMenuVisibility entry', () {
    test('type A only DBT Entry', () async {
      final prefs = await prefsForUserType('A');
      final ids = DashboardMenuVisibility(prefs)
          .itemsFor(DashboardTab.entry)
          .map((e) => e.id)
          .toSet();
      expect(ids, {DashboardModuleId.dbtEntry});
    });

    test('type M only BMC + DCS collection', () async {
      final prefs = await prefsForUserType('M');
      final ids = DashboardMenuVisibility(prefs)
          .itemsFor(DashboardTab.entry)
          .map((e) => e.id)
          .toSet();
      expect(
        ids,
        {
          DashboardModuleId.bmcEntry,
          DashboardModuleId.dcsCollection,
        },
      );
    });

    test('type B has no entry items', () async {
      final prefs = await prefsForUserType('B');
      expect(
        DashboardMenuVisibility(prefs).itemsFor(DashboardTab.entry),
        isEmpty,
      );
    });

    test('vendor hides DBT Entry when day-wise approve mode', () async {
      final prefs = await prefsForUserType('V', dbtApprove: '1');
      final ids = DashboardMenuVisibility(prefs)
          .itemsFor(DashboardTab.entry)
          .map((e) => e.id)
          .toSet();
      expect(ids.contains(DashboardModuleId.dbtEntry), isFalse);
      expect(ids.contains(DashboardModuleId.approveDbt), isTrue);
    });
  });

  group('DashboardMenuVisibility report', () {
    test('type B shows transport + tanker testing + track tanker', () async {
      final prefs = await prefsForUserType('B');
      final ids = DashboardMenuVisibility(prefs)
          .itemsFor(DashboardTab.report)
          .map((e) => e.id)
          .toSet();
      expect(
        ids,
        {
          DashboardModuleId.transportReport,
          DashboardModuleId.tankerTesting,
          DashboardModuleId.liveTracking,
        },
      );
    });

    test('type M shows BMC truck sheet + DCS BMC register', () async {
      final prefs = await prefsForUserType('M');
      final ids = DashboardMenuVisibility(prefs)
          .itemsFor(DashboardTab.report)
          .map((e) => e.id)
          .toSet();
      expect(
        ids,
        {
          DashboardModuleId.bmcTruckSheet,
          DashboardModuleId.dcsBmcRegister,
        },
      );
    });

    test('vendor with showFarmer includes society + farmer collection',
        () async {
      final prefs = await prefsForUserType('V', showFarmer: '1');
      final ids = DashboardMenuVisibility(prefs)
          .itemsFor(DashboardTab.report)
          .map((e) => e.id)
          .toSet();
      expect(ids.contains(DashboardModuleId.societyCollection), isTrue);
      expect(ids.contains(DashboardModuleId.farmerCollection), isTrue);
      expect(ids.contains(DashboardModuleId.milkBillPrint), isTrue);
    });
  });

  group('DashboardMenuVisibility masters / header', () {
    test('type A only Update DCS Masters', () async {
      final prefs = await prefsForUserType('A');
      final ids = DashboardMenuVisibility(prefs)
          .itemsFor(DashboardTab.masters)
          .map((e) => e.id)
          .toSet();
      expect(ids, {DashboardModuleId.updateDcsMasters});
    });

    test('type M has no masters', () async {
      final prefs = await prefsForUserType('M');
      expect(
        DashboardMenuVisibility(prefs).itemsFor(DashboardTab.masters),
        isEmpty,
      );
    });

    test('vendor header uses vendor name + VLC code', () async {
      final prefs = await prefsForUserType(
        'V',
        vendorName: 'Demo Vendor',
        vlcCode: 'V001',
      );
      expect(
        DashboardMenuVisibility(prefs).headerSubtitle(),
        'Demo Vendor [V001]',
      );
    });

    test('type A header is null', () async {
      final prefs = await prefsForUserType('A', vendorName: 'X');
      expect(DashboardMenuVisibility(prefs).headerSubtitle(), isNull);
    });
  });
}
