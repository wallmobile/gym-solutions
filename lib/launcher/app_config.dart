class AppConfig {
  final String? appName;
  final String? packageName;
  String? apiKey;
  final String? splashLogoAsset;
  final String? iOSAppId;
  final String? appVersion;

  AppConfig({this.appName, this.packageName, this.apiKey, this.splashLogoAsset, this.iOSAppId = '', this.appVersion = ""});
}
