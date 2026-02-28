
import 'simple_package_platform_interface.dart';

class SimplePackage {
  Future<String?> getCustomData() {
    return SimplePackagePlatform.instance.getNativeString();
  }
}
