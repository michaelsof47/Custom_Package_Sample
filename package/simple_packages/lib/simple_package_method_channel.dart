import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'simple_package_platform_interface.dart';

/// An implementation of [SimplePackagePlatform] that uses method channels.
class MethodChannelSimplePackage extends SimplePackagePlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('simple_package');

  @override
  Future<String?> getNativeString() async {
    final version = await methodChannel.invokeMethod<String>('getNativeString');
    return version;
  }
}
