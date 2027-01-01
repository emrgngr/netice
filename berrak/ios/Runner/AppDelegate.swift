import Flutter
import UIKit
import UniformTypeIdentifiers

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private let documents = Documents()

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
    let documents = self.documents
    channel.setMethodCallHandler { call, result in
      switch call.method {
      case "disk":
        let v = try? URL(fileURLWithPath: NSHomeDirectory()).resourceValues(forKeys: [
          .volumeTotalCapacityKey, .volumeAvailableCapacityForImportantUsageKey,
        ])
        result([
          "total": Int64(v?.volumeTotalCapacity ?? 0),
          "free": v?.volumeAvailableCapacityForImportantUsage ?? 0,
        ])
      case "durum":
        UIDevice.current.isBatteryMonitoringEnabled = true
        let d = UIDevice.current
        var m: [String: Any] = [
          "model": d.model, "system": "\(d.systemName) \(d.systemVersion)",
          "charging": d.batteryState == .charging || d.batteryState == .full,
          "ram": Int64(ProcessInfo.processInfo.physicalMemory),
          "up": Int64(ProcessInfo.processInfo.systemUptime * 1000),
        ]
        if d.batteryLevel >= 0 { m["battery"] = Int((d.batteryLevel * 100).rounded()) }
        result(m)
      case "belgeSec":
        documents.pick(result)
      case "belgeSil":
        documents.remove(call.arguments as? [String] ?? [], result)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }
}

/// Telefonun kendi dosya penceresi. Uygulama yalnız burada seçilen dosyaları görür.
class Documents: NSObject, UIDocumentPickerDelegate {
  private var picking: FlutterResult?
  private var urls: [String: URL] = [:]

  func pick(_ result: @escaping FlutterResult) {
    picking?([])
    picking = nil
    let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
    var top = scenes.flatMap { $0.windows }.first { $0.isKeyWindow }?.rootViewController
    while let next = top?.presentedViewController { top = next }
    guard let host = top else {
      return result(FlutterError(code: "pencere", message: "Dosya penceresi açılamadı.", details: nil))
    }
    picking = result
    let picker = UIDocumentPickerViewController(forOpeningContentTypes: [.item], asCopy: false)
    picker.allowsMultipleSelection = true
    picker.delegate = self
    host.present(picker, animated: true)
  }

  func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
    picking?([])
    picking = nil
  }

  func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt picked: [URL]) {
    var list: [[String: Any]] = []
    for url in picked {
      let open = url.startAccessingSecurityScopedResource()
      defer { if open { url.stopAccessingSecurityScopedResource() } }
      let v = try? url.resourceValues(forKeys: [.fileSizeKey, .contentModificationDateKey])
      urls[url.absoluteString] = url
      list.append([
        "id": url.absoluteString,
        "name": url.lastPathComponent,
        "size": Int64(v?.fileSize ?? 0),
        "at": Int64((v?.contentModificationDate?.timeIntervalSince1970 ?? 0) * 1000),
        "canDelete": true,
      ])
    }
    picking?(list)
    picking = nil
  }

  func remove(_ ids: [String], _ result: @escaping FlutterResult) {
    let targets = ids.compactMap { id in urls[id].map { (id, $0) } }
    DispatchQueue.global(qos: .userInitiated).async {
      var gone: [String] = []
      for (id, url) in targets {
        let open = url.startAccessingSecurityScopedResource()
        defer { if open { url.stopAccessingSecurityScopedResource() } }
        var problem: NSError?
        NSFileCoordinator().coordinate(writingItemAt: url, options: .forDeleting, error: &problem) { u in
          if (try? FileManager.default.removeItem(at: u)) != nil { gone.append(id) }
        }
      }
      let done = gone
      DispatchQueue.main.async { result(done) }
    }
  }
}
