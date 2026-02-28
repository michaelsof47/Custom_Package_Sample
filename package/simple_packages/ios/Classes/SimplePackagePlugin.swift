import Flutter
import UIKit

public class SimplePackagePlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "simple_package", binaryMessenger: registrar.messenger())
    let instance = SimplePackagePlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    if(call.method == "getNativeString") {
      result("Hello Software Engineer! Ini iOS Native")
    } else {
      result(FlutterMethodNotImplemented)
    }
  }
}
