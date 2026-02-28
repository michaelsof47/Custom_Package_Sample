import 'package:flutter_test/flutter_test.dart';
import 'package:simple_package/simple_package.dart';
import 'package:simple_package/simple_package_platform_interface.dart';
import 'package:simple_package/simple_package_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockSimplePackagePlatform
    with MockPlatformInterfaceMixin
    implements SimplePackagePlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
  
  @override
  Future<String?> getNativeString() {
    throw UnimplementedError();
  }
}

void main() {
  final SimplePackagePlatform initialPlatform = SimplePackagePlatform.instance;

  test('$MethodChannelSimplePackage is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelSimplePackage>());
  });

  test('getPlatformVersion', () async {
    SimplePackage simplePackagePlugin = SimplePackage();
    MockSimplePackagePlatform fakePlatform = MockSimplePackagePlatform();
    SimplePackagePlatform.instance = fakePlatform;

    expect(await simplePackagePlugin.getCustomData(), '42');
  });
}
