import 'package:shared_preferences/shared_preferences.dart';

import '../constants/storage_keys.dart';

/// SharedPreferences wrapper matching native SharedPrefs usage.
class PrefsService {
  PrefsService(this._prefs);

  final SharedPreferences _prefs;

  Future<void> save(String key, String? value) async {
    if (value == null) {
      await _prefs.remove(key);
      return;
    }
    await _prefs.setString(key, value);
  }

  String getString(String key, [String defaultValue = '']) {
    return _prefs.getString(key) ?? defaultValue;
  }

  Future<void> saveBool(String key, bool value) => _prefs.setBool(key, value);

  bool getBool(String key, [bool defaultValue = false]) {
    return _prefs.getBool(key) ?? defaultValue;
  }

  Future<void> clearSession() async {
    const keys = [
      StorageKeys.loginStatus,
      StorageKeys.prefMccCode,
      StorageKeys.prefMccName,
      StorageKeys.prefUserAppType,
      StorageKeys.prefVendorCode,
      StorageKeys.prefVlcCodeUploader,
      StorageKeys.prefVendorName,
      StorageKeys.prefCurrentUserCode,
      StorageKeys.prefCurrentUserName,
      StorageKeys.prefMccCodeVlcUploader,
      StorageKeys.prefDcsMilkCollectionType,
      StorageKeys.prefMpCode,
      StorageKeys.prefMpCodeVlcUploader,
      StorageKeys.prefMpName,
      StorageKeys.prefResult,
      StorageKeys.prefZoneCode,
      StorageKeys.prefZoneName,
      StorageKeys.prefAppUserCode,
      StorageKeys.prefAppUserPassword,
    ];
    for (final key in keys) {
      await _prefs.remove(key);
    }
  }

  bool get isLoggedIn => getString(StorageKeys.loginStatus) == 'true';

  String get userAppType => getString(StorageKeys.prefUserAppType);

  String get currentUserName => getString(StorageKeys.prefCurrentUserName);

  String get currentUserCode => getString(StorageKeys.prefCurrentUserCode);

  String get mccName => getString(StorageKeys.prefMccName);

  String get zoneCode => getString(StorageKeys.prefZoneCode);

  String get zoneName => getString(StorageKeys.prefZoneName);

  String get selectedLocationCode =>
      getString(StorageKeys.prefSelectedLocationCode);

  String get sessionBaseUrl => getString(StorageKeys.prefBaseUrl);

  String get vendorName => getString(StorageKeys.prefVendorName);

  String get vendorCode => getString(StorageKeys.prefVendorCode);

  String get vlcCodeUploader => getString(StorageKeys.prefVlcCodeUploader);

  String get mpCode => getString(StorageKeys.prefMpCode);

  String get mccCode => getString(StorageKeys.prefMccCode);

  String get mccCodeVlcUploader =>
      getString(StorageKeys.prefMccCodeVlcUploader);

  String get showFarmer => getString(StorageKeys.prefShowFarmer);

  String get showImage => getString(StorageKeys.prefShowImage);

  String get viewDcsMilk => getString(StorageKeys.viewDcsMilk);

  String get dbtDcsApprove => getString(StorageKeys.prefDbtDcsApprove);

  String get descriptionFlag => getString(StorageKeys.prefDescription);
}
