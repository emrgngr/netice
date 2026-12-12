/// Açık lisanslı soru kaynakları: uygulamadaki "Açık kaynaklar ve lisanslar"
/// sayfası ve soruların dayanak satırı bu listeyi kullanır. Yalnız ticari
/// kullanıma izin veren lisanslar (MIT, CC BY, kamu malı) alınır; NC (ticari
/// olmayan) ve ND (değiştirilemez) lisanslar alınmaz.
library;

class OpenSource {
  final String name;
  final String owner;
  final String license;
  final String licenseUrl;
  final String url;
  final String used; // uygulamada nerede (Türkçe kaynak, tr() ile)
  final String changes; // yapılan uyarlama (Türkçe kaynak, tr() ile)
  final List<String> subjectIds;
  const OpenSource({
    required this.name,
    required this.owner,
    required this.license,
    required this.licenseUrl,
    required this.url,
    required this.used,
    required this.changes,
    this.subjectIds = const [],
  });
}

const openSources = <OpenSource>[
  OpenSource(
    name: 'GSM8K (Grade School Math 8K)',
    owner: 'OpenAI',
    license: 'MIT License · Copyright (c) 2021 OpenAI',
    licenseUrl: 'https://github.com/openai/grade-school-math/blob/master/LICENSE',
    url: 'https://github.com/openai/grade-school-math',
    used: 'Matematik problemleri (SAT, ACT, GRE, GMAT, GED, CAT): 8.787 soru',
    changes: 'Soru metni aynen alındı; çözüm adımları sadeleştirildi, 4 çeldirici şık eklendi, sorular adım sayısına göre üç zorluk düzeyine ayrıldı.',
    subjectIds: ['gsm8k'],
  ),
  OpenSource(
    name: 'Tatoeba',
    owner: 'Tatoeba Association',
    license: 'CC BY 2.0 FR (Creative Commons Attribution 2.0 France)',
    licenseUrl: 'https://creativecommons.org/licenses/by/2.0/fr/',
    url: 'https://tatoeba.org',
    used: 'Çeviri soruları: 20 dil ↔ Türkçe (YDS, YÖKDİL, YDT) ve 9 dil ↔ İngilizce (Goethe, DELF, DELE, HSK, JLPT, TOPIK...): 11.278 soru',
    changes: 'Cümle çiftleri aynen alındı; çeldirici şıklar aynı veritabanının başka cümleleridir, sorular uzunluğa göre üç zorluk düzeyine ayrıldı. Her soruda cümle numaraları ve katkıcı adları yazar.',
    subjectIds: ['ceviri_ingilizce', 'ceviri_almanca', 'ceviri_fransizca', 'ceviri_arapca', 'ceviri_rusca', 'ceviri_cince', 'ceviri_danimarkaca', 'ceviri_ermenice', 'ceviri_gurcuce', 'ceviri_hollandaca', 'ceviri_japonca', 'ceviri_korece', 'ceviri_lehce', 'ceviri_macarca', 'ceviri_portekizce', 'ceviri_rumence', 'ceviri_ukraynaca', 'ceviri_farsca', 'ceviri_yunanca', 'ceviri_bulgarca', 'tatoeba_deu', 'tatoeba_fra', 'tatoeba_spa', 'tatoeba_ita', 'tatoeba_por', 'tatoeba_rus', 'tatoeba_cmn', 'tatoeba_jpn', 'tatoeba_kor'],
  ),
  OpenSource(
    name: 'USCIS 2025 Civics Test (128 Questions and Answers)',
    owner: 'U.S. Citizenship and Immigration Services',
    license: 'Public domain (17 U.S.C. § 105)',
    licenseUrl: 'https://www.usa.gov/government-copyright',
    url: 'https://www.uscis.gov/citizenship/find-study-materials-and-resources/study-for-the-test',
    used: 'ABD vatandaşlık sınavı (USCIS): 124 soru',
    changes: 'Resmî sorular aynen alındı ve beş şıklı soruya çevrildi; doğru şık resmî kabul edilen cevaplardan biridir, çeldiriciler bizim yazımızdır. Açıklamada tüm kabul edilen cevaplar yazar. Kişiye göre değişen 4 soru alınmadı.',
    subjectIds: ['us_civics'],
  ),
  OpenSource(
    name: 'Project Gutenberg',
    owner: 'Project Gutenberg Literary Archive Foundation',
    license: 'Public domain',
    licenseUrl: 'https://www.gutenberg.org/policy/permission.html',
    url: 'https://www.gutenberg.org',
    used: 'Okuma parçaları: İngilizce, Almanca, Fransızca ve İspanyolca klasik eserlerden 27 parça, 109 soru',
    changes: 'Parçalar eserlerden aynen alındı; sorular, açıklamalar ve konu anlatımları bizim özgün yazımızdır.',
    subjectIds: ['gutenberg_en', 'gutenberg_de', 'gutenberg_fr', 'gutenberg_es'],
  ),
];
