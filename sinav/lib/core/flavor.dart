/// Hangi uygulama derleniyor: Netice Sınav ya da Netice Kolluk.
///
/// İki uygulama aynı kodu ve aynı içeriği kullanır. Netice Kolluk,
/// `--dart-define=NETICE_APP=kolluk` ile derlenir ve yalnız kolluk sınavlarını
/// (Güvenlik grubu) ve onların derslerini gösterir. Mağaza kimliği, adı ve
/// simgesi derlemeden önce `tool/kolluk/kimlik.py` ile değiştirilir.
library;

import 'package:flutter/foundation.dart';

class AppFlavor {
  AppFlavor._();

  static const String id = String.fromEnvironment('NETICE_APP', defaultValue: 'sinav');

  /// Netice Kolluk derlemesi mi?
  static const bool kolluk = id == 'kolluk';

  /// Canlı yarışmayı bu cihaz kurabilir mi (yerel ağ sunucusu açar)?
  /// Netice Kolluk Mac derlemesinde sunucu izni yok (App Store otomatik
  /// denetimi kabul etmedi); orada yarışma kurma girişleri gizlenir.
  static bool get canliYarismaKurabilir => !(kolluk && defaultTargetPlatform == TargetPlatform.macOS);

  /// Uygulamanın görünen adı.
  static const String name = kolluk ? 'Netice Kolluk' : 'Netice Sınav';

  /// Yatay logoda "Netice"nin altındaki altın yazı.
  static const String altYazi = 'KOLLUK';

  /// İlk açılışta seçili sınav.
  static const String defaultExam = kolluk ? 'guv_polis_okullari' : 'kpss_lisans';

  /// Netice Kolluk'ta gösterilen sınav grubu.
  static const String kollukGroup = 'Güvenlik';

  /// Mağaza kimliği (Android uygulama kimliği / iOS paket kimliği).
  static const String storeId = kolluk ? 'com.netice.kolluk' : 'com.netice.sinav';

  /// Sürüm dosyası (`reklamlar` dalında).
  static const String feedName = kolluk ? 'kolluk' : 'sinav';

  /// Web sitesindeki sayfa.
  /// Netice Kolluk'un sitedeki sayfası. Netice Sınav'daki "Netice Kolluk'u
  /// indir" kartı buraya gider; mağaza bağlantıları açılınca sayfada olacak.
  static const String kollukSayfasi = 'https://www.neticeoptik.com/netice-kolluk.html';
  static const String websiteUrl = kolluk ? 'https://www.neticeoptik.com/netice-kolluk.html' : 'https://www.neticeoptik.com/sinav';

  /// Ekrandaki metinlerde uygulama adı: Netice Kolluk derlemesinde "Netice Sınav"
  /// yerine "Netice Kolluk" yazılır (çeviriler dahil; marka adı çevrilmez).
  static String brand(String s) => kolluk && s.contains('Netice Sınav') ? s.replaceAll('Netice Sınav', 'Netice Kolluk') : s;
}
