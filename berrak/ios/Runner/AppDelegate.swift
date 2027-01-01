import AVFoundation
import Flutter
import Photos
import UIKit
import UniformTypeIdentifiers

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private let documents = Documents()
  private let shrinker = Shrinker()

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
    let shrinker = self.shrinker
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
      case "videoKucult":
        shrinker.start(call.arguments as? [String: Any] ?? [:], channel, result)
      case "videoDurdur":
        shrinker.stop()
        result(true)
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

/// Videonun küçük bir kopyasını yazar; özgün videoya dokunmaz.
class Shrinker {
  private var session: AVAssetExportSession?
  private var timer: Timer?
  private var busy = false

  func start(_ a: [String: Any], _ channel: FlutterMethodChannel, _ result: @escaping FlutterResult) {
    guard !busy, let id = a["id"] as? String, let out = a["out"] as? String, let side = a["side"] as? Int,
      let asset = PHAsset.fetchAssets(withLocalIdentifiers: [id], options: nil).firstObject
    else {
      return result(FlutterError(code: "video", message: "Video okunamadı.", details: nil))
    }
    busy = true
    UIApplication.shared.isIdleTimerDisabled = true
    let options = PHVideoRequestOptions()
    options.isNetworkAccessAllowed = false  // yalnız iCloud'da duran video indirilmez
    options.version = .current
    let preset = side >= 1080 ? AVAssetExportPreset1920x1080 : AVAssetExportPreset1280x720
    PHImageManager.default().requestExportSession(forVideo: asset, options: options, exportPreset: preset) { s, _ in
      DispatchQueue.main.async {
        guard let s = s else {
          self.end()
          return result(FlutterError(code: "video", message: "Bu video telefonda değil ya da okunamadı.", details: nil))
        }
        self.session = s
        s.outputURL = URL(fileURLWithPath: out)
        s.outputFileType = .mp4
        s.shouldOptimizeForNetworkUse = true
        self.timer = Timer.scheduledTimer(withTimeInterval: 0.4, repeats: true) { _ in
          channel.invokeMethod("ilerleme", arguments: Double(s.progress))
        }
        s.exportAsynchronously {
          DispatchQueue.main.async {
            self.end()
            switch s.status {
            case .completed: result(true)
            case .cancelled: result(false)
            default: result(FlutterError(code: "video", message: "Bu video küçültülemedi.", details: nil))
            }
          }
        }
      }
    }
  }

  func stop() { session?.cancelExport() }

  private func end() {
    timer?.invalidate()
    timer = nil
    session = nil
    busy = false
    UIApplication.shared.isIdleTimerDisabled = false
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
