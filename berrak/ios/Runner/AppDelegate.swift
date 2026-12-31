import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    guard let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "NeticeCihaz") else { return }
    let channel = FlutterMethodChannel(name: "netice/cihaz", binaryMessenger: registrar.messenger())
    channel.setMethodCallHandler { call, result in
      guard call.method == "disk" else { return result(FlutterMethodNotImplemented) }
      let v = try? URL(fileURLWithPath: NSHomeDirectory()).resourceValues(forKeys: [
        .volumeTotalCapacityKey, .volumeAvailableCapacityForImportantUsageKey,
      ])
      result([
        "total": Int64(v?.volumeTotalCapacity ?? 0),
        "free": v?.volumeAvailableCapacityForImportantUsage ?? 0,
      ])
    }
  }
}
