import BackgroundTasks
import Flutter
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var kanal: FlutterMethodChannel?

  /// Bildirime dokunularak açıldıysa gidilecek ekran; Flutter bir kez okur.
  private var hedef: String?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    MevzuatDenetimi.kaydet()
    let sonuc = super.application(application, didFinishLaunchingWithOptions: launchOptions)
    UNUserNotificationCenter.current().delegate = self
    return sonuc
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    let ch = FlutterMethodChannel(
      name: "netice_sinav/hatirlatma", binaryMessenger: engineBridge.applicationRegistrar.messenger())
    kanal = ch
    ch.setMethodCallHandler { [weak self] call, result in
      let merkez = UNUserNotificationCenter.current()
      switch call.method {
      case "izinDurumu":
        merkez.getNotificationSettings { a in
          DispatchQueue.main.async { result(Bildirimler.acik(a)) }
        }
      case "izin":
        merkez.requestAuthorization(options: [.alert, .sound]) { oldu, _ in
          DispatchQueue.main.async { result(oldu) }
        }
      case "ayarAc":
        if let u = URL(string: UIApplication.openSettingsURLString) { UIApplication.shared.open(u) }
        result(nil)
      case "kur":
        YarisHatirlatma.kur(call.arguments as? [String: Any] ?? [:])
        result(nil)
      case "mevzuatKur":
        MevzuatDenetimi.kur(call.arguments as? [String: Any] ?? [:])
        result(nil)
      case "acilis":
        result(self?.hedef)
        self?.hedef = nil
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  override func userNotificationCenter(
    _ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse,
    withCompletionHandler completionHandler: @escaping () -> Void
  ) {
    guard let h = response.notification.request.content.userInfo["ac"] as? String else {
      super.userNotificationCenter(center, didReceive: response, withCompletionHandler: completionHandler)
      return
    }
    // Uygulama kapalıyken dokunulduysa Flutter hazır olunca "acilis" ile okur.
    hedef = h
    kanal?.invokeMethod("ac", arguments: h) { [weak self] cevap in
      if !(cevap is FlutterError) && !(FlutterMethodNotImplemented.isEqual(cevap)) { self?.hedef = nil }
    }
    completionHandler()
  }
}

enum Bildirimler {
  static func acik(_ a: UNNotificationSettings) -> Bool {
    a.authorizationStatus == .authorized || a.authorizationStatus == .provisional
  }

  static func icerik(_ baslik: String, _ metin: String, hedef: String) -> UNMutableNotificationContent {
    let i = UNMutableNotificationContent()
    i.title = baslik
    i.body = metin
    i.sound = .default
    i.userInfo = ["ac": hedef]
    return i
  }
}

/// "Günün yarışı seni bekliyor": önümüzdeki iki haftanın bildirimleri kurulur,
/// uygulama her açıldığında yenilenir. O gün yarışıldıysa o günün bildirimi kurulmaz.
enum YarisHatirlatma {
  private static let gunSayisi = 14

  static func kur(_ v: [String: Any]) {
    let merkez = UNUserNotificationCenter.current()
    merkez.removePendingNotificationRequests(withIdentifiers: (0..<gunSayisi).map { "yaris-\($0)" })
    let dakika = v["dakika"] as? Int ?? -1
    guard dakika >= 0 else { return }
    let bicim = DateFormatter()
    bicim.locale = Locale(identifier: "en_US_POSIX")
    bicim.calendar = Calendar(identifier: .gregorian)
    bicim.dateFormat = "yyyy-MM-dd"
    let takvim = Calendar(identifier: .gregorian)
    let seri = v["seriMetin"] as? String ?? ""
    for n in 0..<gunSayisi {
      guard let gun = takvim.date(byAdding: .day, value: n, to: Date()) else { continue }
      let ad = bicim.string(from: gun)
      if ad == v["bittiGun"] as? String { continue }
      var an = takvim.dateComponents([.year, .month, .day], from: gun)
      an.hour = dakika / 60
      an.minute = dakika % 60
      if let t = takvim.date(from: an), t <= Date() { continue }
      let metin = !seri.isEmpty && ad == v["seriGun"] as? String ? seri : v["metin"] as? String ?? ""
      merkez.add(
        UNNotificationRequest(
          identifier: "yaris-\(n)",
          content: Bildirimler.icerik(v["baslik"] as? String ?? "", metin, hedef: "yaris"),
          trigger: UNCalendarNotificationTrigger(dateMatching: an, repeats: false)))
    }
  }
}

/// Mevzuat değişikliği listesini arka planda okur (zamanını iPhone belirler).
/// Kullanıcının konularında yeni değişiklik varsa kısa bildirim çıkarır.
/// Sunucuya hiçbir bilgi gönderilmez.
enum MevzuatDenetimi {
  private static let is_ = "com.netice.mevzuat"
  private static let veriAnahtari = "netice_mevzuat_bildirim"
  private static let haberAnahtari = "netice_mevzuat_haber"

  static func kaydet() {
    BGTaskScheduler.shared.register(forTaskWithIdentifier: is_, using: nil) { gorev in
      planla()
      let indirme = denetle { oldu in gorev.setTaskCompleted(success: oldu) }
      gorev.expirationHandler = { indirme?.cancel() }
    }
  }

  static func kur(_ v: [String: Any]) {
    guard let d = try? JSONSerialization.data(withJSONObject: v) else { return }
    UserDefaults.standard.set(d, forKey: veriAnahtari)
    if v["acik"] as? Bool == true {
      planla()
    } else {
      BGTaskScheduler.shared.cancel(taskRequestWithIdentifier: is_)
    }
  }

  private static func planla() {
    let istek = BGAppRefreshTaskRequest(identifier: is_)
    istek.earliestBeginDate = Date(timeIntervalSinceNow: 6 * 60 * 60)
    try? BGTaskScheduler.shared.submit(istek)
  }

  private static func sozluk(_ d: Data?) -> [String: Any]? {
    guard let d = d else { return nil }
    return (try? JSONSerialization.jsonObject(with: d)) as? [String: Any]
  }

  private static func denetle(_ bitti: @escaping (Bool) -> Void) -> URLSessionDataTask? {
    guard let v = sozluk(UserDefaults.standard.data(forKey: veriAnahtari)), v["acik"] as? Bool == true,
      let adres = URL(string: v["adres"] as? String ?? "")
    else {
      bitti(true)
      return nil
    }
    let t = URLSession.shared.dataTask(with: adres) { d, _, _ in
      guard let liste = sozluk(d)?["degisiklikler"] as? [[String: Any]] else { return bitti(false) }
      let konular = Set(v["konular"] as? [String] ?? [])
      let haber = Set(UserDefaults.standard.stringArray(forKey: haberAnahtari) ?? [])
      let bilinen = haber.union(v["bilinen"] as? [String] ?? [])
      let uygulama = v["uygulama"] as? String ?? ""
      let yeni = liste.filter { k in
        guard let id = k["id"] as? String, !id.isEmpty, !bilinen.contains(id) else { return false }
        let benim = k["konular"] as? [String] ?? []
        return (k["uygulamalar"] as? [String] ?? []).contains(uygulama)
          && (benim.isEmpty || benim.contains(where: konular.contains))
      }
      guard let ilk = yeni.first else { return bitti(true) }
      UNUserNotificationCenter.current().getNotificationSettings { a in
        guard Bildirimler.acik(a) else { return bitti(true) }
        let tek = yeni.count == 1
        let metin = tek ? (ilk["kisa"] as? String ?? ilk["baslik"] as? String ?? "") : v["cokMetin"] as? String ?? ""
        let hedef = "mevzuat:" + (tek ? ilk["id"] as? String ?? "" : "")
        UNUserNotificationCenter.current().add(
          UNNotificationRequest(
            identifier: "mevzuat", content: Bildirimler.icerik(v["baslik"] as? String ?? "", metin, hedef: hedef),
            trigger: nil)
        ) { hata in
          if hata == nil {
            UserDefaults.standard.set(Array(haber.union(yeni.compactMap { $0["id"] as? String })), forKey: haberAnahtari)
          }
          bitti(hata == nil)
        }
      }
    }
    t.resume()
    return t
  }
}
