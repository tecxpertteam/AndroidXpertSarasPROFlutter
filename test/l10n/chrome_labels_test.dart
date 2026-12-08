import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/l10n/app_localizations.dart';

void main() {
  test('form and dialog chrome labels differ en vs hi', () async {
    final en = await AppLocalizations.delegate.load(const Locale('en'));
    final hi = await AppLocalizations.delegate.load(const Locale('hi'));

    expect(en.approve, 'Approve');
    expect(hi.approve, 'मंज़ूरी देना');

    expect(en.noDcsFound, 'No DCS found');
    expect(hi.noDcsFound, 'कोई डीसीएस नहीं मिला');

    expect(en.searchFarmer, 'Search farmer');
    expect(hi.searchFarmer, 'किसान खोजें');

    expect(en.ok, 'OK');
    expect(hi.ok, 'ठीक');
  });
}
