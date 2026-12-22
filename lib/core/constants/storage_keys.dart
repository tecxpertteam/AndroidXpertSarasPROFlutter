/// Mirrors native PrefConstants keys exactly.
class StorageKeys {
  StorageKeys._();

  static const String prefBaseUrl = 'PREF_BASE_URL';
  static const String prefPointOfSalesUrl = 'PREF_POINT_OF_SALES_BASE_URL';
  static const String prefSelectedLocationCode = 'PREF_SELECTED_LOCATION_CODE';

  static const String prefMccCode = 'PREF_MCC_CODE';
  static const String prefMccName = 'PREF_MCC_NAME';
  static const String prefUserAppType = 'PREF_USER_APP_TYPE';
  static const String prefVendorCode = 'PREF_VENDOR_CODE';
  static const String prefVlcCodeUploader = 'PREF_VLC_CODE_UPLOADER';
  static const String prefVendorName = 'PREF_VENDOR_NAME';
  static const String prefCurrentUserCode = 'PREF_CURRENT_USER_CODE';
  static const String prefCurrentUserName = 'PREF_CURRENT_USER_NAME';
  static const String prefDcsMilkCollectionType = 'PREF_DCS_MILK_COLLECTION_TYPE';
  static const String prefMpCode = 'PREF_MP_CODE';
  static const String prefMpCodeVlcUploader = 'PREF_MP_CODE_VLC_UPLOADER';
  static const String prefMpName = 'PREF_MP_NAME';
  static const String prefResult = 'PREF_RESULT';
  static const String prefZoneCode = 'PREF_ZONE_CODE';
  static const String prefZoneName = 'PREF_ZONE_NAME';
  /// Native PrefConstants.PREF_DESCRIPTION also points at "PREF_RESULT".
  static const String prefDescription = 'PREF_RESULT';
  static const String prefShowFarmer = 'PREF_SHOW_FARMER';
  static const String prefShowImage = 'PREF_SHOW_IMAGE';
  static const String viewDcsMilk = 'VIEW_DCS_MILK';
  static const String prefDbtDcsApprove = 'PREF_DBT_DCS_APPROVE';
  static const String prefDecimalSetting = 'PREF_DECIMAL_SETTING';
  static const String prefMccCodeVlcUploader = 'PREF_Mcc_Code_VLC_Uploader';
  static const String prefAppUserCode = 'PREF_APP_USER_CODE';
  static const String prefAppUserPassword = 'PREF_APP_USER_PASSWORD';
  static const String loginStatus = 'LOGIN_STATUS';
  static const String prefLanguage = 'PREF_LANGUAGE';
  static const String prefAdapterAddressKey = 'pref_adapter_address_key';
  static const String prefBluetoothDeviceType = 'PREF_BLUETOOTH_DEVICE_TYPE';
  static const String prefWeightDevice = 'PREF_WEIGHT_DEVICE';
  static const String prefPrinterDevice = 'PREF_PRINTER_DEVICE';
  static const String prefMilkAnalyzerDevice = 'PREF_MILK_ANALYZER_DEVICE';
  static const String prefPrinterName = 'PREF_PRINTER_NAME';
  static const String prefWeightName = 'PREF_WEIGHT_NAME';
  static const String prefTerminalSettingsNew = 'PREF_TERMINAL_SETTINGS_NEW';
  static const String prefWeightBrand = 'PREF_WEIGHT_BRAND';
  static const String prefMilkAnalyzerBrand = 'PREF_MILK_ANALYZER_BRAND';
  static const String prefWeightBaud = 'PREF_WEIGHT_BAUD';
  static const String prefMilkAnalyzerBaud = 'PREF_MILK_ANALYZER_BAUD';
  static const String prefWeightDataBit = 'PREF_WEIGHT_DATA_BIT';
  static const String prefMilkAnalyzerDataBit = 'PREF_MILK_ANALYZER_DATA_BIT';
  static const String prefWeightStopBit = 'PREF_WEIGHT_STOP_BIT';
  static const String prefMilkAnalyzerStopBit = 'PREF_MILK_ANALYZER_STOP_BIT';
  static const String prefWeightParity = 'PREF_WEIGHT_PARITY';
  static const String prefMilkAnalyzerParity = 'PREF_MILK_ANALYZER_PARITY';

  static const String prefAndroidSecureId = 'PREF_ANDROID_SECURE_ID';
  static const String prefAndroidDeviceMfg = 'PREF_ANDROID_DEVICE_MFG';
  static const String prefAndroidOsVersion = 'PREF_ANDROID_OS_VERSION';
  static const String prefDeviceInstallId = 'PREF_DEVICE_INSTALL_ID';

  /// Local-only FCM token cache (native `onNewToken` never POSTed to server).
  static const String prefFcmDeviceToken = 'PREF_DEVICE_TOKEN';

  /// Native PrefConstants.PREF_GAUGE — "1" when BMCDCS Apply Gaze is on.
  static const String prefGauge = 'PREF_GAUGE';

  static const String themeMode = 'theme_mode';

  /// Offline JSON cache — not present in native PrefConstants.
  static const String cacheUnionLocations = 'CACHE_UNION_LOCATIONS';
  static const String cacheCustomerCare = 'CACHE_CUSTOMER_CARE';
  static const String cacheTransporterRoutes = 'CACHE_TRANSPORTER_ROUTES';
  static const String cacheDemandItemCodes = 'CACHE_DEMAND_ITEM_CODES';
}
