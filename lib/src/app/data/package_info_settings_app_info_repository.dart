import 'package:package_info_plus/package_info_plus.dart';
import 'package:settings_feature/settings_feature.dart';

class PackageInfoSettingsAppInfoRepository
    implements SettingsAppInfoRepository {
  @override
  Future<String> loadAppVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    return packageInfo.version;
  }
}
