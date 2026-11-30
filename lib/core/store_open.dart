// Mağaza bağlantısını açar. Android'de Google Play bağlantısı doğrudan
// Play Store uygulamasında açılır (market://); tarayıcıya düşmez. Olmazsa
// (Play Store yoksa) aynı sayfa web adresiyle açılır.
import 'dart:io' show Platform;

import 'package:url_launcher/url_launcher.dart';

Future<bool> openStoreLink(String url) async {
  final u = Uri.parse(url);
  if (Platform.isAndroid && u.host == 'play.google.com' && u.queryParameters['id'] != null) {
    try {
      final market = Uri.parse('market://details?id=${u.queryParameters['id']}');
      if (await launchUrl(market, mode: LaunchMode.externalApplication)) return true;
    } catch (_) {}
  }
  return launchUrl(u, mode: LaunchMode.externalApplication);
}
