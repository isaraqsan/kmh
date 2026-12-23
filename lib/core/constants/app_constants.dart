class AppConstants {
  AppConstants._();

  static const String appName = 'Base Flutter';

  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;

  static const int pageSize = 20;

  static const String dateFormat = 'dd/MM/yyyy';
  static const String dateTimeFormat = 'dd/MM/yyyy HH:mm';
  static const String timeFormat = 'HH:mm';
  static const String apiDateFormat = 'yyyy-MM-dd';

  static const Duration tourRecordingInterval = Duration(seconds: 3);
  static const double tourMaxAcceptedAccuracyMeters = 30;
  static const double tourStoppedSpeedKmh = 1;
  static const String osmUserAgentPackageName = 'com.base.base_flutter';
}
