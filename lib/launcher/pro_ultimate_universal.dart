
import 'package:strong_kiddo/utils/app_string.dart';
import '../main_common.dart';
import 'app_config.dart';

void main() {
  commonMain(
    AppConfig(
      appName: AppString.universal,
      packageName: AppString.universalPackageName,
      apiKey: AppString.universalApiKey,
      splashLogoAsset: AppString.universalLogoAsset,
    ),
  );
}
