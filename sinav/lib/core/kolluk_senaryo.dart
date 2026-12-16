/// Saha senaryoları: "Olay yerinde ne yapardın?"
///
/// Her senaryo kısa bir olay anlatır ve adım adım karar sorar. Her seçeneğin
/// açıklaması resmî metindeki maddeye dayanır; dayanak satırı Kolluk
/// kütüphanesinde o maddeyi açar. Olaylar kurgudur, hükümler resmî metinden
/// özetlenmiştir (kütüphanedeki tam metin esastır).
library;

class SenaryoSecenek {
  final String metin;
  final bool dogru;
  final String aciklama;
  const SenaryoSecenek(this.metin, this.dogru, this.aciklama);
}

class SenaryoAdim {
  final String soru;
  final List<SenaryoSecenek> secenekler;

  /// Kolluk kütüphanesi kimliği (km_*) ve madde ("m. 4/A", "m. 91/3").
  final String kanun;
  final String madde;
  const SenaryoAdim(this.soru, this.secenekler, this.kanun, this.madde);

  /// "m. 91/3" → "91"; "m. 4/A" → "4/A" (fıkra değil, harfli madde).
  String get maddeNo {
    final m = RegExp(r'm\. (\d+(?:/[A-ZÇĞİÖŞÜ])?)').firstMatch(madde);
    return m?.group(1) ?? '';
  }
}

/// Dayanak satırında görünen kısa adlar (kütüphanedeki "kisa" ile aynı).
const senaryoKaynakAdlari = <String, String>{
  'km_pvsk': '2559 s. PVSK',
  'km_cmk': '5271 s. CMK',
  'km_gozalti': 'Gözaltı Yön.',
  'km_6284': '6284 s. K.',
  'km_ktk': '2918 s. KTK',
};

class KollukSenaryo {
  final String id;
  final String baslik;

  /// Kimin için: "Tüm kolluk", "Polis" vb.
  final String kimin;
  final String olay;
  final List<SenaryoAdim> adimlar;
  const KollukSenaryo(this.id, this.baslik, this.kimin, this.olay, this.adimlar);
}

const kollukSenaryolari = <KollukSenaryo>[
  KollukSenaryo(
    'durdurma',
    'Gece devriyesinde durdurma',
    'Polis',
    'Gece 02.30. Kapalı bir iş yerinin önünde, kapüşonlu biri sizi görünce hızla uzaklaşmaya başlıyor. Bölgede son bir haftada iki iş yeri hırsızlığı olmuş.',
    [
      SenaryoAdim('Kişiyi durdurabilmen için kanun ne arar?', [
        SenaryoSecenek('Tecrübene ve durumdan edindiğin izlenime dayanan makul bir sebep', true,
            'PVSK m. 4/A: durdurma yetkisi için polisin tecrübesine ve içinde bulunulan durumdan edindiği izlenime dayanan makul bir sebep gerekir. Süreklilik arz eden, keyfî durdurma yapılamaz.'),
        SenaryoSecenek('Cumhuriyet savcısının yazılı emri', false,
            'Durdurma için savcı emri aranmaz; PVSK m. 4/A makul sebebe bağlar. Yazılı emir, önleme ve adli aramada söz konusudur.'),
        SenaryoSecenek('Hiçbir şart gerekmez; polis istediğini durdurabilir', false,
            'PVSK m. 4/A keyfî ve süreklilik arz eden durdurmayı açıkça yasaklar; makul sebep şarttır.'),
      ], 'km_pvsk', 'm. 4/A'),
      SenaryoAdim('Montunun altında sert bir cisim olduğundan yeterli şüphen var. Ne yapabilirsin?', [
        SenaryoSecenek('Zarar verilmesini önlemek için gerekli tedbiri alırım; el ile dıştan kontrol edebilirim', true,
            'PVSK m. 4/A: silah veya tehlikeli eşya bulunduğu hususunda yeterli şüphede, kendine veya başkasına zarar verilmesini önleyecek tedbirler alınabilir.'),
        SenaryoSecenek('Montunu ve kazağını çıkarmasını isterim', false,
            'PVSK m. 4/A bu amaçla kişinin üzerindeki elbisenin çıkarılmasının istenemeyeceğini açıkça söyler.'),
        SenaryoSecenek('Hemen gözaltına alırım', false,
            'Şüphe tek başına gözaltı sebebi değildir. Gözaltı CMK m. 91\'deki şartlara bağlıdır.'),
      ], 'km_pvsk', 'm. 4/A'),
      SenaryoAdim('Kişi kimlik göstermiyor, adını da söylemiyor; kimliği belirlenemiyor. Ne yaparsın?', [
        SenaryoSecenek('Kişiyi tutar, durumu derhâl Cumhuriyet savcısına bildiririm', true,
            'PVSK m. 4/A: kimliği belirlenemeyen kişi tutularak durumdan derhâl Cumhuriyet savcısı haberdar edilir; kimliği açıkça anlaşılıncaya kadar gözaltına alınır. Kimlik belirlenince bu hâle derhâl son verilir.'),
        SenaryoSecenek('Bir şey yapamam, bırakmam gerekir', false,
            'PVSK m. 4/A kimliği belirlenemeyen kişinin tutulabileceğini düzenler.'),
        SenaryoSecenek('Kimliğini söyleyene kadar ekip otosunda bekletirim, kimseye haber vermem', false,
            'Savcıya derhâl haber verilmesi zorunludur (PVSK m. 4/A); kayıt dışı bekletme olmaz.'),
      ], 'km_pvsk', 'm. 4/A'),
    ],
  ),
  KollukSenaryo(
    'sucustu',
    'Vatandaşın yakaladığı hırsız',
    'Tüm kolluk',
    'Bir market çalışanı, kasadan para alıp kaçmaya çalışan birini yakalamış ve size teslim ediyor. Şüpheli bağırıp çağırıyor.',
    [
      SenaryoAdim('Market çalışanının yakalaması hukuka uygun mu?', [
        SenaryoSecenek('Evet; suçu işlerken rastlanan kişiyi herkes geçici olarak yakalayabilir', true,
            'CMK m. 90/1: kişiye suçu işlerken rastlanması hâlinde herkes tarafından geçici olarak yakalama yapılabilir.'),
        SenaryoSecenek('Hayır; yakalama yetkisi yalnız kolluktadır', false,
            'CMK m. 90/1 suçüstü hâllerinde herkese geçici yakalama yetkisi tanır.'),
        SenaryoSecenek('Ancak hâkim kararı varsa', false,
            'Suçüstünde geçici yakalama için hâkim kararı aranmaz (CMK m. 90/1).'),
      ], 'km_cmk', 'm. 90/1'),
      SenaryoAdim('Şüpheliyi teslim aldın. Hangi sıra doğru?', [
        SenaryoSecenek('Önce kaçmasını ve zarar vermesini önleyecek tedbirleri alır, sonra kanuni haklarını derhâl bildiririm', true,
            'CMK m. 90/4: kolluk, kaçmasını, kendisine veya başkalarına zarar vermesini önleyecek tedbirleri aldıktan sonra yakalanan kişiye kanuni haklarını derhâl bildirir.'),
        SenaryoSecenek('Haklarını karakola vardıktan sonra, ifadeden hemen önce bildiririm', false,
            'Bildirim "derhâl" yapılır (CMK m. 90/4); ifade anına bırakılmaz.'),
        SenaryoSecenek('Bağırdığı için hak bildirimini atlarım', false,
            'Hak bildirimi zorunludur; önce güvenlik tedbiri alınır, sonra bildirim yapılır (CMK m. 90/4).'),
      ], 'km_cmk', 'm. 90/4'),
      SenaryoAdim('Sonraki adım ne olmalı?', [
        SenaryoSecenek('Kişi ve olay hakkında Cumhuriyet savcısına hemen bilgi verir, emri doğrultusunda işlem yaparım', true,
            'CMK m. 90/5: yakalanıp kolluğa teslim edilen kişi ve olay hakkında Cumhuriyet savcısına hemen bilgi verilerek emri doğrultusunda işlem yapılır.'),
        SenaryoSecenek('Market sahibiyle anlaşırlarsa kimseye haber vermeden bırakırım', false,
            'Teslim alınan kişi hakkında savcıya hemen bilgi verilmesi zorunludur (CMK m. 90/5).'),
        SenaryoSecenek('Kendi kararımla 24 saat gözaltında tutarım', false,
            'Gözaltına karar, kural olarak Cumhuriyet savcısınındır (CMK m. 91/1).'),
      ], 'km_cmk', 'm. 90/5'),
    ],
  ),
  KollukSenaryo(
    'gozalti_suresi',
    'Gözaltı süresi ne zaman doluyor?',
    'Tüm kolluk',
    'Saat 10.00\'da tek başına işlenmiş bir yaralama suçundan yakalanan şüpheli, savcının talimatıyla gözaltına alındı. Ertesi gün bir arkadaşın "Süre uzatılır, sorun yok" diyor.',
    [
      SenaryoAdim('Tek kişinin işlediği bu suçta gözaltı süresi en çok ne kadar?', [
        SenaryoSecenek('Yakalama anından itibaren 24 saat (en yakın hâkime gönderme için zorunlu süre hariç)', true,
            'CMK m. 91/1: gözaltı süresi, yakalama yerine en yakın hâkime gönderilmesi için zorunlu süre hariç, yakalama anından itibaren 24 saati geçemez. Bu zorunlu süre 12 saatten fazla olamaz.'),
        SenaryoSecenek('48 saat', false, 'Bireysel suçta genel kural 24 saattir (CMK m. 91/1).'),
        SenaryoSecenek('4 gün', false, '4 gün, kolluk amirinin gözaltı kararında toplu suçlar için hâkim önüne çıkarma üst sınırıdır (CMK m. 91/4); bu olaya uymaz.'),
      ], 'km_cmk', 'm. 91/1'),
      SenaryoAdim('Hangi durumda savcı gözaltı süresini uzatabilir?', [
        SenaryoSecenek('Toplu olarak işlenen suçlarda; her defasında 1 günü geçmemek üzere 3 gün süreyle, yazılı emirle', true,
            'CMK m. 91/3: toplu suçlarda delil toplamadaki güçlük veya şüpheli sayısının çokluğu nedeniyle savcı, süreyi her defasında bir günü geçmemek üzere üç gün süreyle uzatılmasına yazılı emir verebilir; emir gözaltına alınana derhâl tebliğ edilir.'),
        SenaryoSecenek('Her suçta, sözlü talimatla', false, 'Uzatma yalnız toplu suçlarda ve yazılı emirle olur (CMK m. 91/3).'),
        SenaryoSecenek('Kolluk amiri istediğinde', false, 'Uzatma yetkisi Cumhuriyet savcısınındır (CMK m. 91/3).'),
      ], 'km_cmk', 'm. 91/3'),
      SenaryoAdim('Şüphelinin eşi gözaltına itiraz etmek istiyor. Nereye başvurur?', [
        SenaryoSecenek('Hemen serbest bırakılmayı sağlamak için sulh ceza hâkimine', true,
            'CMK m. 91/5: yakalanan, müdafii, kanuni temsilcisi, eşi ya da birinci veya ikinci derece kan hısımı sulh ceza hâkimine başvurabilir; hâkim evrak üzerinde derhâl ve en geç 24 saat dolmadan karar verir.'),
        SenaryoSecenek('Valiliğe', false, 'Başvuru mercii sulh ceza hâkimidir (CMK m. 91/5).'),
        SenaryoSecenek('İtiraz hakkı yoktur', false, 'CMK m. 91/5 eşe açıkça başvuru hakkı tanır.'),
      ], 'km_cmk', 'm. 91/5'),
    ],
  ),
  KollukSenaryo(
    'ifade',
    'İfade alırken',
    'Tüm kolluk',
    'Hırsızlık şüphelisinin ifadesini alacaksın. Şüpheli "Avukat istiyorum ama param yok" diyor, sonra da "Hiçbir şey söylemeyeceğim" ekliyor.',
    [
      SenaryoAdim('Avukat isteyen ama seçecek durumda olmayan şüpheli için ne yapılır?', [
        SenaryoSecenek('Baro tarafından bir müdafi görevlendirilir', true,
            'CMK m. 147/1-c: müdafi seçecek durumda olmayan ve müdafi yardımından faydalanmak isteyen kişiye baro tarafından müdafi görevlendirilir.'),
        SenaryoSecenek('Parası olmadığı için müdafisiz devam edilir', false, 'CMK m. 147/1-c baro görevlendirmesini düzenler.'),
        SenaryoSecenek('Ailesi avukat bulana kadar ifade 3 gün ertelenir', false, 'Böyle bir süre yoktur; baro müdafi görevlendirir (CMK m. 147/1-c).'),
      ], 'km_cmk', 'm. 147/1'),
      SenaryoAdim('Şüpheli susmak istiyor. Doğru davranış hangisi?', [
        SenaryoSecenek('Açıklama yapmamanın kanuni hakkı olduğunu söyler, durumu tutanağa geçiririm', true,
            'CMK m. 147/1-e: yüklenen suç hakkında açıklamada bulunmamasının kanuni hakkı olduğu söylenir. İşlemler ve yapılmadıysa nedenleri tutanağa yazılır (m. 147/1-i).'),
        SenaryoSecenek('Konuşursa cezasının azalacağını söyleyerek ikna ederim', false,
            'Kanunda öngörülmeyen bir yarar vaat etmek yasak ifade alma usulüdür (CMK m. 148). Susma hakkı bildirilir.'),
        SenaryoSecenek('Kimliğini de söylemesine gerek yoktur derim', false,
            'Susma hakkı yüklenen suçla ilgilidir; kimliğe ilişkin soruları doğru cevaplamak zorunludur (CMK m. 147/1-a).'),
      ], 'km_cmk', 'm. 147/1'),
    ],
  ),
  KollukSenaryo(
    'cocuk',
    'Çocuk şüpheli',
    'Tüm kolluk',
    'Bir mahallede iki çocuk bir bisikleti çalarken görülüyor. Biri 11, diğeri 15 yaşında.',
    [
      SenaryoAdim('11 yaşındaki çocuk için doğru işlem hangisi?', [
        SenaryoSecenek('Suç nedeniyle yakalanamaz; kimlik ve suç tespiti için yakalanır, tespitten hemen sonra bırakılır, başsavcılığa bildirilir', true,
            'Gözaltı Yön. m. 19/a: fiili işlediğinde 12 yaşını doldurmamış olanlar suç nedeniyle yakalanamaz; kimlik ve suç tespiti amacıyla yakalanabilir, kimlik tespitinden hemen sonra serbest bırakılır ve durum derhâl başsavcılığa bildirilir.'),
        SenaryoSecenek('Yetişkin gibi gözaltına alınır', false, '12 yaşını doldurmamış çocuk suç nedeniyle yakalanamaz (Gözaltı Yön. m. 19/a).'),
        SenaryoSecenek('Hiçbir işlem yapılmaz, olay kaydedilmez', false, 'Kimlik ve suç tespit edilip başsavcılığa bildirilir (Gözaltı Yön. m. 19/a-2).'),
      ], 'km_gozalti', 'm. 19'),
      SenaryoAdim('15 yaşındaki çocuk yakalandı. Hangisi zorunludur?', [
        SenaryoSecenek('Kendi talebi olmasa bile müdafiden yararlandırılır ve yetişkinlerden ayrı yerde tutulur', true,
            'Gözaltı Yön. m. 19/b: 12–18 yaş arası çocuk yakınları ile müdafiye haber verilerek başsavcılığa sevk edilir, talebi olmasa da müdafiden yararlandırılır, ifadesi müdafi hazırken alınır, yetişkinlerden ayrı tutulur.'),
        SenaryoSecenek('İfadesi müdafi olmadan alınabilir', false, 'Müdafi hazır bulundurulmak şartıyla ifade alınır (Gözaltı Yön. m. 19/b-3).'),
        SenaryoSecenek('Ailesine haber verilmez', false, 'Gözaltına alındığı ana-baba veya vasisine bildirilir (Gözaltı Yön. m. 19/b-1).'),
      ], 'km_gozalti', 'm. 19'),
    ],
  ),
  KollukSenaryo(
    'kelepce',
    'Nakilde kelepçe',
    'Tüm kolluk',
    'Yaşlı ve sakin bir şüpheliyi adliyeye götüreceksin. Direnmiyor, kaçma belirtisi yok. Ekip arkadaşın "Usul böyle, kelepçe tak" diyor.',
    [
      SenaryoAdim('Kelepçe ne zaman takılabilir?', [
        SenaryoSecenek('Kaçacağına ya da kendisi veya başkaları için tehlike oluşturduğuna dair belirti varsa', true,
            'Gözaltı Yön. m. 7: yakalanan veya nakledilen kişiye, kaçacağına ya da kendisi veya başkalarının hayat ve beden bütünlüğü bakımından tehlike arz ettiğine ilişkin belirtilerin varlığı hâlinde kelepçe takılabilir.'),
        SenaryoSecenek('Her nakilde istisnasız', false, 'Kelepçe belirtiye bağlı bir tedbirdir, otomatik değildir (Gözaltı Yön. m. 7).'),
        SenaryoSecenek('Yalnız hâkim kararıyla', false, 'Hâkim kararı aranmaz; belirtilerin varlığına bağlıdır (Gözaltı Yön. m. 7).'),
      ], 'km_gozalti', 'm. 7'),
    ],
  ),
  KollukSenaryo(
    'konut_arama',
    'Gece yarısı konut araması',
    'Tüm kolluk',
    'Uyuşturucu ticareti şüphelisinin evinde delillerin yok edilmek üzere olduğu ihbarı geldi. Saat 23.40; nöbetçi savcıya da hâkime de henüz ulaşamadınız. Kolluk amiri "Yazılı emri ben veririm" diyor.',
    [
      SenaryoAdim('Kolluk amirinin yazılı emri ile konutta arama yapılabilir mi?', [
        SenaryoSecenek('Hayır; konutta arama hâkim kararı veya gecikmesinde sakınca varsa Cumhuriyet savcısının yazılı emriyle yapılır', true,
            'CMK m. 119/1: kolluk amirinin yazılı emri savcıya ulaşılamayan hâllerde kullanılabilir; ancak konutta, işyerinde ve kamuya açık olmayan kapalı alanlarda arama yalnız hâkim kararı veya gecikmesinde sakınca bulunan hâllerde Cumhuriyet savcısının yazılı emriyle yapılabilir.'),
        SenaryoSecenek('Evet; gecikmesinde sakınca olduğu için yeterlidir', false, 'Konut için kolluk amiri emri yetmez (CMK m. 119/1).'),
        SenaryoSecenek('Evet; ev sahibi yoksa her zaman yapılabilir', false, 'Konut araması için karar veya savcı yazılı emri şarttır (CMK m. 119/1).'),
      ], 'km_cmk', 'm. 119/1'),
      SenaryoAdim('Savcının yazılı emri geldi ama savcı aramada hazır olmayacak. Kimler bulunmalı?', [
        SenaryoSecenek('O yer ihtiyar heyetinden veya komşulardan iki kişi', true,
            'CMK m. 119/4: Cumhuriyet savcısı hazır olmaksızın konut, işyeri veya diğer kapalı yerlerde arama yapabilmek için ihtiyar heyetinden veya komşulardan iki kişi bulundurulur.'),
        SenaryoSecenek('Kimsenin bulunması gerekmez', false, 'İki kişi bulundurulur (CMK m. 119/4).'),
        SenaryoSecenek('Şüphelinin avukatı mutlaka hazır olmalı', false, 'Kanun ihtiyar heyetinden veya komşulardan iki kişiyi arar (CMK m. 119/4).'),
      ], 'km_cmk', 'm. 119/4'),
    ],
  ),
  KollukSenaryo(
    'elkoyma',
    'Kolluk amiri emriyle elkoyma',
    'Tüm kolluk',
    'Bir otoparkta, çalıntı olduğu anlaşılan bir motosiklet bulundu. Savcıya ulaşılamadı; kolluk amirinin yazılı emriyle elkoydunuz.',
    [
      SenaryoAdim('Bu elkoyma için sonraki zorunlu adım ve süre nedir?', [
        SenaryoSecenek('24 saat içinde görevli hâkimin onayına sunulur; hâkim 48 saat içinde karar vermezse elkoyma kendiliğinden kalkar', true,
            'CMK m. 127/3: hâkim kararı olmaksızın yapılan elkoyma 24 saat içinde görevli hâkimin onayına sunulur; hâkim kararını elkoymadan itibaren 48 saat içinde açıklar, aksi hâlde elkoyma kendiliğinden kalkar.'),
        SenaryoSecenek('Bir ay içinde savcılığa bildirilir', false, 'Süre 24 saattir ve onay hâkimdendir (CMK m. 127/3).'),
        SenaryoSecenek('Onay gerekmez; amir emri yeterlidir', false, 'Hâkim onayı zorunludur (CMK m. 127/3).'),
      ], 'km_cmk', 'm. 127/3'),
      SenaryoAdim('Motosikletin sahibine ne yapılır?', [
        SenaryoSecenek('Elkoyma işlemi suçtan zarar gören mağdura gecikmeksizin bildirilir', true,
            'CMK m. 127/5: elkoyma işlemi, suçtan zarar gören mağdura gecikmeksizin bildirilir.'),
        SenaryoSecenek('Dava bitene kadar bilgi verilmez', false, 'Mağdura gecikmeksizin bildirilir (CMK m. 127/5).'),
        SenaryoSecenek('Motosiklet hemen sahibine teslim edilir', false, 'Teslim, hâkim/savcı kararına bağlıdır; kanunun burada aradığı mağdura bildirimdir (CMK m. 127/5).'),
      ], 'km_cmk', 'm. 127/5'),
    ],
  ),
  KollukSenaryo(
    'zor_kullanma',
    'Direnen şüpheli ve kaçan şüpheli',
    'Polis',
    'Hakkında yakalama emri bulunan biri, kimlik kontrolünde sana omuz atıp kaçmaya çalışıyor; sonra koşarak uzaklaşıyor.',
    [
      SenaryoAdim('Direnişle karşılaştın. Zor kullanmadan önce kural olarak ne yapılır?', [
        SenaryoSecenek('Direnmeye devam ederse doğrudan zor kullanılacağı ihtarı yapılır', true,
            'PVSK m. 16: zor kullanmadan önce ihtar yapılır; ancak direnmenin mahiyeti ve derecesine göre ihtar yapılmadan da zor kullanılabilir. Zor, kademeli olarak artan nispette kullanılır.'),
        SenaryoSecenek('Doğrudan silah kullanılır', false, 'Zor kademelidir: bedenî kuvvet, maddî güç, şartları varsa silah (PVSK m. 16).'),
        SenaryoSecenek('Savcıdan izin istenir', false, 'Zor kullanma için savcı izni aranmaz; polis derecesini kendisi takdir eder (PVSK m. 16).'),
      ], 'km_pvsk', 'm. 16'),
      SenaryoAdim('Kişi kaçmaya devam ediyor. Yakalama amacıyla silah kullanmadan önce sıra nedir?', [
        SenaryoSecenek('Duyabileceği şekilde "dur" çağrısı, uymazsa uyarı ateşi, yine kaçarsa yakalamayı sağlayacak ölçüde ateş', true,
            'PVSK m. 16: yakalama amacıyla silah kullanmadan önce "dur" çağrısı yapılır; kaçmaya devam ederse önce uyarı amacıyla ateş edilebilir; ısrar edip ele geçirilmesi mümkün olmazsa yakalanmasını sağlamak amacıyla ve sağlayacak ölçüde ateş edilebilir.'),
        SenaryoSecenek('Hiç uyarmadan ateş edilir', false, 'Önce "dur" çağrısı ve uyarı ateşi gelir (PVSK m. 16).'),
        SenaryoSecenek('Kaçan kişiye hiçbir koşulda silah kullanılamaz', false,
            'Yakalama emri bulunan kişinin yakalanması amacıyla, sıraya uyarak ve ölçülü biçimde silah kullanılabilir (PVSK m. 16).'),
      ], 'km_pvsk', 'm. 16'),
    ],
  ),
  KollukSenaryo(
    'aile_ici',
    'Gece yarısı aile içi şiddet ihbarı',
    'Tüm kolluk',
    'Bir kadın, eşinin kendisini öldürmekle tehdit ettiğini ve çocuğuyla evde kalamayacağını söylüyor. Hafta sonu, saat 01.00.',
    [
      SenaryoAdim('Mülki amire ulaşılamıyor. Kolluk amiri hangi tedbiri alabilir?', [
        SenaryoSecenek('Hayati tehlike varsa geçici koruma ve uygun barınma yeri sağlanması', true,
            '6284 s. K. m. 3/2: gecikmesinde sakınca bulunan hâllerde barınma yeri sağlanması (a) ve hayati tehlikede geçici koruma (ç) tedbirleri kolluk amirlerince de alınabilir.'),
        SenaryoSecenek('Hiçbir tedbir alamaz, pazartesiyi bekler', false, 'Kolluk amiri gecikmesinde sakınca bulunan hâllerde bu tedbirleri alabilir (6284 m. 3/2).'),
        SenaryoSecenek('Eşi 6 ay hapseder', false, 'Hapis kolluğun tedbiri değildir; önleyici tedbirler hâkim (m. 5) ya da gecikmede kolluk amiri tarafından alınabilir.'),
      ], 'km_6284', 'm. 3/2'),
      SenaryoAdim('Kolluk amirinin aldığı bu tedbirin akıbeti ne olur?', [
        SenaryoSecenek('En geç ilk iş günü mülki amirin onayına sunulur; 48 saat içinde onaylanmazsa kendiliğinden kalkar', true,
            '6284 s. K. m. 3/2: kolluk amiri evrakı en geç kararın alındığı tarihi takip eden ilk iş günü mülki amirin onayına sunar; 48 saat içinde onaylanmayan tedbirler kendiliğinden kalkar.'),
        SenaryoSecenek('Süresiz geçerlidir', false, 'Mülki amir onayı şarttır (6284 m. 3/2).'),
        SenaryoSecenek('Bir ay içinde hâkime bildirilir', false, 'Onay mercii mülki amir, süre ilk iş günü ve 48 saattir (6284 m. 3/2).'),
      ], 'km_6284', 'm. 3/2'),
      SenaryoAdim('Kadın darp izi göstermiyor ve belge sunamıyor. Tedbir için bu engel mi?', [
        SenaryoSecenek('Hayır; koruyucu tedbir kararı için şiddetin uygulandığına dair delil veya belge aranmaz', true,
            '6284 s. K. m. 8/3: koruyucu tedbir kararı verilebilmesi için şiddetin uygulandığı hususunda delil veya belge aranmaz; önleyici tedbir kararı geciktirilmeksizin verilir.'),
        SenaryoSecenek('Evet; doktor raporu şarttır', false, 'Delil veya belge aranmaz (6284 m. 8/3).'),
        SenaryoSecenek('Evet; iki tanık gerekir', false, 'Delil veya belge aranmaz (6284 m. 8/3).'),
      ], 'km_6284', 'm. 8/3'),
    ],
  ),
  KollukSenaryo(
    'trafik_kaza',
    'Yaralanmalı trafik kazası',
    'Tüm kolluk',
    'Kavşakta iki otomobil çarpıştı; bir sürücü hafif yaralı. Diğer sürücü "Bir şey içmedim, üflemem" diyor.',
    [
      SenaryoAdim('Yaralanmalı kazaya karışan sürücü için alkol/uyuşturucu muayenesi:', [
        SenaryoSecenek('Zorunludur; cihaza itiraz eden veya üflemeyen sürücü sağlık kuruluşuna götürülüp örnek alınır', true,
            'KTK m. 48: yaralanmalı veya ölümlü ya da kollukça müdahil olunan maddi hasarlı kazaya karışan kişinin muayenesi zorunludur; cihazla ölçüme itiraz eden veya izin vermeyen sürücüden sağlık kuruluşunda kan, tükürük veya idrar gibi örnekler alınır.'),
        SenaryoSecenek('Sürücü istemiyorsa yapılmaz', false, 'Yaralanmalı kazada muayene zorunludur (KTK m. 48).'),
        SenaryoSecenek('Yalnız ölümlü kazalarda yapılır', false, 'Yaralanmalı kazalar da kapsamdadır (KTK m. 48).'),
      ], 'km_ktk', 'm. 48'),
      SenaryoAdim('Başka bir kazada yalnız maddi hasar var ve taraflar anlaşıyor. Ne olur?', [
        SenaryoSecenek('Görevlinin gelmesine gerek görmezlerse durumu aralarında yazılı olarak saptayıp ayrılabilirler', true,
            'KTK m. 81: yalnız maddi hasarlı kazalarda kazaya dahil kişilerin tümü, yetkili ve görevli kişinin gelmesine lüzum görmezlerse bunu aralarında yazılı olarak saptayarak kaza yerinden ayrılabilirler.'),
        SenaryoSecenek('Mutlaka kolluk gelene kadar beklemeleri gerekir', false, 'Anlaşma hâlinde yazılı tespitle ayrılabilirler (KTK m. 81).'),
        SenaryoSecenek('Araçlar çekiciyle otoparka alınır', false, 'Kanun anlaşma hâlinde yazılı tespiti yeterli sayar (KTK m. 81).'),
      ], 'km_ktk', 'm. 81'),
    ],
  ),
  KollukSenaryo(
    'yabanci',
    'Yabancı uyruklu şüpheli',
    'Tüm kolluk',
    'Gözaltına alınan şüpheli başka bir ülkenin vatandaşı. Türkçe biliyor; ailesi Türkiye\'de değil.',
    [
      SenaryoAdim('Gözaltı durumu kime bildirilir?', [
        SenaryoSecenek('Yazılı olarak karşı çıkmazsa vatandaşı olduğu devletin konsolosluğuna; ayrıca savcının emriyle bir yakınına veya belirlediği kişiye', true,
            'CMK m. 95: yakalanma veya gözaltı savcının emriyle bir yakınına ya da belirlediği kişiye gecikmeksizin haber verilir; yabancı ise yazılı olarak karşı çıkmaması hâlinde durumu konsolosluğuna bildirilir.'),
        SenaryoSecenek('Hiç kimseye bildirilmez', false, 'Bildirim zorunludur (CMK m. 95).'),
        SenaryoSecenek('Konsolosluğa, kişinin itirazına rağmen bildirilir', false, 'Yazılı olarak karşı çıkarsa konsolosluğa bildirilmez (CMK m. 95/2).'),
      ], 'km_cmk', 'm. 95'),
    ],
  ),
];
