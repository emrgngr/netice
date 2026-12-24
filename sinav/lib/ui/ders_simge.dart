import 'package:material_ui/material_ui.dart';

import '../content/all.g.dart';
import '../core/models.dart';
import 'kolluk_rehber_screen.dart' show dersSimge;

Subject? _ders(String ad) => allSubjects.where((s) => s.name == ad).firstOrNull;

/// Sonuçta ders yalnız adıyla durur; rengi içerikteki dersten bulunur.
Color? dersAdiRenk(String ad) {
  final s = _ders(ad);
  return s == null ? null : Color(s.color);
}

/// Dersi okumadan tanıtan simge. Sıra önemlidir: özel adlar genel adlardan önce gelir.
IconData dersAdiSimge(String ad) {
  final id = _ders(ad)?.id ?? '';
  final kolluk = dersSimge(id);
  if (id.isNotEmpty && kolluk != Icons.menu_book_outlined) return kolluk;
  final k = '$id ${ad.toLowerCase()}';
  bool has(List<String> w) => w.any(k.contains);
  if (has(['ceviri', 'çeviri'])) return Icons.translate_rounded;
  if (has(['inkilap', 'inkılap', 'tarih'])) return Icons.account_balance_rounded;
  if (has(['cograf', 'coğraf'])) return Icons.public_rounded;
  if (has(['geometri'])) return Icons.square_foot_rounded;
  if (has(['istatistik'])) return Icons.bar_chart_rounded;
  if (has(['matematik', 'sayisal', 'sayısal'])) return Icons.calculate_rounded;
  if (has(['mantik', 'mantık', 'felsefe'])) return Icons.psychology_rounded;
  if (has(['fizik'])) return Icons.bolt_rounded;
  if (has(['kimya'])) return Icons.science_rounded;
  if (has(['biyoloji'])) return Icons.biotech_rounded;
  if (has(['fen_', 'fen bil'])) return Icons.science_rounded;
  if (has(['vatandas', 'vatandaş', 'anayasa', 'hukuk'])) return Icons.balance_rounded;
  if (has(['guncel', 'güncel'])) return Icons.newspaper_rounded;
  if (has(['edebiyat'])) return Icons.auto_stories_rounded;
  if (has(['turkce', 'türkçe'])) return Icons.spellcheck_rounded;
  if (has(['din_', 'din kült', 'ae_din'])) return Icons.volunteer_activism_rounded;
  if (has(['egitim_bil', 'eğitim bil', 'cocuk', 'çocuk', 'okul', 'ozel_egitim'])) return Icons.school_rounded;
  if (has(['beden'])) return Icons.sports_soccer_rounded;
  if (has(['muzik', 'müzik'])) return Icons.music_note_rounded;
  if (has(['gorsel', 'görsel'])) return Icons.palette_rounded;
  if (has(['bilisim', 'bilişim'])) return Icons.computer_rounded;
  if (has(['iktisat', 'maliye', 'ekonomi'])) return Icons.trending_up_rounded;
  if (has(['muhasebe'])) return Icons.receipt_long_rounded;
  if (has(['isletme', 'işletme'])) return Icons.business_center_rounded;
  if (has(['tus', 'dus', 'ilkyardim', 'ilk yardım', 'saglik', 'sağlık'])) return Icons.medical_services_rounded;
  if (has(['trafik'])) return Icons.traffic_rounded;
  if (has(['ingilizce', 'almanca', 'fransizca', 'arapca', 'rusca', 'grammar', 'ielts', 'toefl', 'deutsch', 'yds', 'vocab', 'reading'])) return Icons.language_rounded;
  return Icons.menu_book_rounded;
}
