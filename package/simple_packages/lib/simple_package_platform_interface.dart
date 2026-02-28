import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'simple_package_method_channel.dart';

abstract class SimplePackagePlatform extends PlatformInterface {
  /// Constructs a SimplePackagePlatform.
  SimplePackagePlatform() : super(token: _token);

  static final Object _token = Object();

  static SimplePackagePlatform _instance = MethodChannelSimplePackage();

  /// The default instance of [SimplePackagePlatform] to use.
  ///
  /// Defaults to [MethodChannelSimplePackage].
  static SimplePackagePlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [SimplePackagePlatform] when
  /// they register themselves.
  static set instance(SimplePackagePlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getNativeString() {
    throw UnimplementedError('getNativeString() has not been implemented.');
  }
}
