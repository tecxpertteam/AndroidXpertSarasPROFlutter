import 'dart:io';

import 'package:android_id/android_id.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:uuid/uuid.dart';

import '../constants/storage_keys.dart';
import 'prefs_service.dart';

class DeviceIdentity {
  const DeviceIdentity({
    required this.androidSecureId,
    required this.deviceMfg,
    required this.osVersion,
    required this.installId,
  });

  final String androidSecureId;
  final String deviceMfg;
  final String osVersion;
  final String installId;
}

/// Mirrors native DeviceIdentityHelper.
class DeviceIdentityService {
  DeviceIdentityService(this._prefs);

  final PrefsService _prefs;
  final _deviceInfo = DeviceInfoPlugin();
  final _androidIdPlugin = const AndroidId();

  Future<DeviceIdentity> getIdentity() async {
    var androidSecureId = _prefs.getString(StorageKeys.prefAndroidSecureId);
    if (androidSecureId.isEmpty) {
      if (Platform.isAndroid) {
        androidSecureId = await _androidIdPlugin.getId() ?? '';
      } else {
        androidSecureId = const Uuid().v4();
      }
      await _prefs.save(StorageKeys.prefAndroidSecureId, androidSecureId);
    }

    var installId = _prefs.getString(StorageKeys.prefDeviceInstallId);
    if (installId.isEmpty) {
      installId = const Uuid().v4();
      await _prefs.save(StorageKeys.prefDeviceInstallId, installId);
    }

    var deviceMfg = 'Flutter';
    var osVersion = 'Unknown';

    if (Platform.isAndroid) {
      final info = await _deviceInfo.androidInfo;
      deviceMfg = '${info.manufacturer} ${info.model}'.trim();
      osVersion = 'Android ${info.version.release}';
    } else if (Platform.isIOS) {
      final info = await _deviceInfo.iosInfo;
      deviceMfg = '${info.name} ${info.model}'.trim();
      osVersion = 'iOS ${info.systemVersion}';
    }

    await _prefs.save(StorageKeys.prefAndroidDeviceMfg, deviceMfg);
    await _prefs.save(StorageKeys.prefAndroidOsVersion, osVersion);

    return DeviceIdentity(
      androidSecureId: androidSecureId,
      deviceMfg: deviceMfg,
      osVersion: osVersion,
      installId: installId,
    );
  }
}
