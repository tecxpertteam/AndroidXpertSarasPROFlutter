import 'package:shared_preferences/shared_preferences.dart';
import 'package:saras_pro/core/constants/storage_keys.dart';
import 'package:saras_pro/core/services/prefs_service.dart';

Future<PrefsService> createTestPrefs({
  Map<String, Object> values = const {},
}) async {
  SharedPreferences.setMockInitialValues(Map<String, Object>.from(values));
  final prefs = await SharedPreferences.getInstance();
  return PrefsService(prefs);
}

Future<PrefsService> prefsForUserType(
  String type, {
  String showFarmer = '0',
  String viewDcsMilk = '0',
  String dbtApprove = '0',
  String vendorName = '',
  String vlcCode = '',
  String mccName = '',
  String mccCodeUploader = '',
}) {
  return createTestPrefs(
    values: {
      StorageKeys.prefUserAppType: type,
      StorageKeys.prefShowFarmer: showFarmer,
      StorageKeys.viewDcsMilk: viewDcsMilk,
      StorageKeys.prefDbtDcsApprove: dbtApprove,
      StorageKeys.prefVendorName: vendorName,
      StorageKeys.prefVlcCodeUploader: vlcCode,
      StorageKeys.prefMccName: mccName,
      StorageKeys.prefMccCodeVlcUploader: mccCodeUploader,
    },
  );
}
