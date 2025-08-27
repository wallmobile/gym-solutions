
import 'package:strong_kiddo/utils/app_string.dart';
import '../main_common.dart';
import 'app_config.dart';

void main() {
  commonMain(
    AppConfig(
      appName: AppString.proUltimateGym,
      packageName: AppString.proUltimateGymPackageName,
      apiKey: AppString.proUltimateGymApiKey,
      splashLogoAsset: AppString.proUltimateGymLogoAsset,
    ),
  );
}
