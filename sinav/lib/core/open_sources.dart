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
];
