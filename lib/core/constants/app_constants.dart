class AppConstants {
  AppConstants._();

  static const String appName = 'Saras Procurement';
  static const String appPackage = 'com.tecxpert.saras_pro';
  /// Native SplashActivity uses 3000ms; keep a short brand beat after first frame.
  static const Duration splashDuration = Duration(milliseconds: 1500);

  /// User_APP_Type values that open the main dashboard (native Splash/Login).
  static const dashboardUserTypes = {'V', 'A', 'M', 'F', 'B'};
  static const rpUserType = 'R';
  static const zoneUserType = 'Z';
}
