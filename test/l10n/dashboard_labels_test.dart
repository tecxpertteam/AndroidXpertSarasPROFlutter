import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/dashboard/domain/entities/dashboard_menu_item.dart';
import 'package:saras_pro/l10n/app_localizations.dart';
import 'package:saras_pro/l10n/dashboard_labels.dart';

void main() {
  test('English and Hindi labels differ for key menus', () async {
    final en = await AppLocalizations.delegate.load(const Locale('en'));
    final hi = await AppLocalizations.delegate.load(const Locale('hi'));

    expect(dashboardTabLabel(en, DashboardTab.entry), 'Entry');
    expect(dashboardTabLabel(hi, DashboardTab.entry), 'प्रवेश');

    expect(
      dashboardModuleLabel(en, DashboardModuleId.dbtEntry),
      'DBT Entry',
    );
    expect(
      dashboardModuleLabel(hi, DashboardModuleId.dbtEntry),
      'डीबीटी प्रवेश',
    );

    expect(
      dashboardModuleLabel(en, DashboardModuleId.milkBillPrint),
      'Milk Bill Print',
    );
    expect(
      dashboardModuleLabel(hi, DashboardModuleId.milkBillPrint),
      'दूध बिल प्रिंट',
    );
  });

  test('every module id has a non-empty label in both locales', () async {
    final en = await AppLocalizations.delegate.load(const Locale('en'));
    final hi = await AppLocalizations.delegate.load(const Locale('hi'));
    for (final id in DashboardModuleId.values) {
      expect(dashboardModuleLabel(en, id), isNotEmpty, reason: 'en $id');
      expect(dashboardModuleLabel(hi, id), isNotEmpty, reason: 'hi $id');
    }
  });
}
