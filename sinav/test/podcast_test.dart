import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/podcast.dart';
import 'package:netice_sinav/core/podcast_player.dart';

const not = '''
Osmanlı Kuruluş Dönemi

Osmanlı Beyliği 1299 yılında Söğüt ve Domaniç çevresinde kuruldu. Kurucusu Osman Bey'dir. Beylik, Bizans sınırında bulunduğu için gaza ve cihat anlayışıyla hızla büyüdü. Bu dönemde komşu beyliklerle çoğunlukla iyi ilişkiler kuruldu.

Orhan Bey Dönemi
Orhan Bey döneminde Bursa fethedildi ve başkent yapıldı. İlk Osmanlı parası bu dönemde basıldı. Yaya ve müsellem adıyla ilk düzenli ordu kuruldu. İznik'te ilk medrese açıldı; bu önemli bir gelişmedir. Divan teşkilatının temelleri atıldı, vb. kurumlar oluştu.

I. Murat Dönemi
Edirne'nin fethiyle başkent Edirne'ye taşındı. Pençik sistemi ile savaş esirlerinden asker alınmasına devşirme denir. Yeniçeri Ocağı kuruldu. 1389 I. Kosova Savaşı'nda Balkanlardaki Osmanlı hâkimiyeti pekişti. Tımar sistemi yaygınlaştırıldı ve dirlik düzeni güçlendi.
''';

void main() {
  test('cümle bölme: kısaltma ve sıra sayılarında bölmez', () {
    final s = PodcastBuilder.sentences('Tımar, dirlik vb. kurumlar vardı. 1. Dünya Savaşı 1914\'te başladı. Kısa.');
    expect(s, ['Tımar, dirlik vb. kurumlar vardı.', '1. Dünya Savaşı 1914\'te başladı.']);
  });

  test('başlıklar bölüm olur', () {
    final secs = PodcastBuilder.splitSections(not);
    expect(secs.map((e) => e.$1), ['Osmanlı Kuruluş Dönemi', 'Orhan Bey Dönemi', 'I. Murat Dönemi']);
  });

  test('nottan podcast: giriş, başlıklar, Unutma, kapanış; süre bütçesi', () {
    for (final l in PodcastLength.values) {
      final e = PodcastBuilder.fromText(id: 'x', title: 'Osmanlı', text: not, length: l);
      final names = e.chapters.map((c) => c.title).toList();
      expect(names.first, 'Giriş');
      expect(names.last, 'Kapanış');
      expect(names, contains('Orhan Bey Dönemi'));
      expect(names, contains('Unutma!'));
      expect(e.words, lessThanOrEqualTo((l.words * 1.3).round()));
      // Unutma bölümündeki cümleler tanım/sayı içerir.
      final unutma = e.chapters.firstWhere((c) => c.title == 'Unutma!');
      expect(unutma.lines.length, greaterThan(1));
    }
  });

  test('okunuş: kısaltmalar ve işaretler', () {
    expect(PodcastBuilder.speakable('I. Murat ve II. Mehmet'), 'Birinci Murat ve İkinci Mehmet');
    expect(PodcastBuilder.speakable('M.Ö. 3000 vb. %20 artış | **önemli**'), 'milattan önce 3000 ve benzeri yüzde 20 artış, önemli');
  });

  test('konudan podcast: Sınavda çıkar, hap bilgiler, Kendini dene', () {
    final t = Content.topic('osmanli_kurulus')!;
    final e = PodcastBuilder.fromTopic(t, length: PodcastLength.medium);
    final names = e.chapters.map((c) => c.title).toList();
    expect(names, containsAll(['Giriş', 'Sınavda çıkar', 'Hap bilgiler', 'Kendini dene', 'Kapanış']));
    expect(names.indexOf('Kendini dene'), lessThan(names.indexOf('Kapanış')));
    final quiz = e.chapters.firstWhere((c) => c.title == 'Kendini dene');
    expect(quiz.lines.any((l) => l.pause > 0), isTrue);
    // ignore: avoid_print
    print(e.transcript);
  });

  test('JSON gidiş dönüş', () {
    final e = PodcastBuilder.fromText(id: 'x', title: 'Osmanlı', text: not);
    final back = PodcastEpisode.fromJson(e.toJson());
    expect(back.transcript, e.transcript);
    expect(back.length, e.length);
    expect(back.elapsed(2, 0), e.elapsed(2, 0));
  });

  test('İngilizce satır tanıma (YDS notları)', () {
    expect(PodcastPlayer.looksEnglish('The passive voice is used when the action is more important than the doer.'), isTrue);
    expect(PodcastPlayer.looksEnglish('Edilgen yapı, eylemi yapan önemli olmadığında kullanılır.'), isFalse);
  });

  test('yapay zekâ podcasti: iki sunucu, Unutma, sorular, kayıt', () {
    final e = PodcastBuilder.fromAi(
      id: 'not:1:orta:yz',
      title: 'Tanzimat',
      source: 'not:1',
      data: {
        'chapters': [
          {
            'title': 'Neden ilan edildi?',
            'lines': [
              {'host': 'B', 'text': 'Tanzimat neden bu kadar önemli?'},
              {'host': 'A', 'text': 'Çünkü padişah ilk kez kendi yetkisini sınırladı, vb. haklar tanındı.'},
              {'host': 'A', 'text': ''},
            ],
          },
          {'title': 'Boş', 'lines': []},
        ],
        'key_points': ['Tanzimat 1839’da ilan edildi.'],
        'quiz': [
          {'question': 'Tanzimat ne zaman ilan edildi?', 'options': ['1839', '1856'], 'answer': 0, 'explanation': ''},
          {'question': 'Bozuk', 'options': ['a'], 'answer': 2, 'explanation': ''},
        ],
      },
    );
    expect(e.ai, isTrue);
    expect([for (final c in e.chapters) c.title], ['Giriş', 'Neden ilan edildi?', 'Unutma!', 'Kendini dene', 'Kapanış']);
    expect(e.chapters[1].lines.first.second, isTrue);
    expect(e.chapters[1].lines[1].second, isFalse);
    expect(e.chapters[1].lines[1].text, contains('ve benzeri'));
    final back = PodcastEpisode.fromJson(e.toJson());
    expect(back.ai, isTrue);
    expect(back.lineCount, e.lineCount);
  });

  test('ses sırası: doğal ve kurulu sesler önce', () {
    final vs = [
      const TtsVoice('tr-tr-x-ama-network', 'tr-TR', quality: 'very high', network: true),
      const TtsVoice('tr-tr-x-cfs-local', 'tr-TR', quality: 'normal'),
      const TtsVoice('tr-tr-x-efu-local', 'tr-TR', quality: 'very high', notInstalled: true),
      const TtsVoice('Yelda (Enhanced)', 'tr-TR', quality: 'enhanced', gender: 'female'),
    ]..sort((a, b) => b.score.compareTo(a.score));
    expect(vs.first.name, 'tr-tr-x-ama-network');
    expect(vs.last.notInstalled, isTrue);
  });
}
