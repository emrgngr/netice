// Tutanak formunda "Delil ekle": eşyanın marka, model, seri no, renk, ölçü ve
// mühür bilgilerini tek tek sorar; alana numaralı döküm olarak yazar.
import 'package:material_ui/material_ui.dart';

import '../core/delil.dart';
import '../core/kolluk_tutanak.dart';
import '../l10n/l10n.dart';
import 'theme.dart';
import 'widgets.dart';

/// Delil dökümü yazılabilen alanlar (şablonun o anki dildeki adları).
Set<String> delilAlanlari(KollukTutanakSablon t) => {
      for (final a in t.alanlar)
        if (a == tr('Eşya / delil (cins, adet, özellik)') ||
            a == tr('Cihaz (marka, model, seri / IMEI)') ||
            a == tr('İade edilen eşya') ||
            a == tr('Malzeme (cins, seri no, adet)') ||
            a == tr('Teslim edilen silah, cihaz ve malzeme') ||
            a == tr('Gösterilen yer ve anlatılanlar') ||
            a == tr('Olay yerinde görülenler') ||
            a == tr('Araçtaki eşyalar') ||
            a == tr('Kaybolan eşya / belge (seri no)') ||
            a == tr('Silahın cinsi, marka, seri no'))
          a,
    };

/// Hazır delil türü: cinsini yazar, neyin sorulacağını o türe göre anlatır.
class _Tur {
  final IconData ikon;
  final String ad;
  final Map<DelilAlani, String> ipucu;
  const _Tur(this.ikon, this.ad, this.ipucu);
}

List<_Tur> _turler() => [
      _Tur(Icons.smartphone_rounded, tr('Cep telefonu'), {
        DelilAlani.seri: tr('IMEI numarası (*#06# ile görülür)'),
        DelilAlani.olcu: tr('Ekran boyu, hafıza'),
        DelilAlani.ozellik: tr('Açık / kapalı, uçak modu, ekran çatlağı, kılıf, SIM kart'),
      }),
      _Tur(Icons.laptop_mac_rounded, tr('Bilgisayar / dijital cihaz'), {
        DelilAlani.olcu: tr('Ekran boyu, disk kapasitesi'),
        DelilAlani.ozellik: tr('Açık / kapalı, adaptör, çizik, çıkartma'),
      }),
      _Tur(Icons.gps_fixed_rounded, tr('Silah'), {
        DelilAlani.olcu: tr('Çap ve namlu boyu'),
        DelilAlani.ozellik: tr('Dolu / boş, şarjör, emniyet, tadilat, seri no silinmiş mi'),
      }),
      _Tur(Icons.adjust_rounded, tr('Fişek / kovan'), {
        DelilAlani.olcu: tr('Çap'),
        DelilAlani.ozellik: tr('Dolu / boş, dip tablası yazısı'),
      }),
      _Tur(Icons.content_cut_rounded, tr('Bıçak / kesici alet'), {
        DelilAlani.olcu: tr('Namlu boyu ve toplam boy (cm)'),
        DelilAlani.ozellik: tr('Leke var mı, sustalı mı, ağzı tek mi çift mi'),
      }),
      _Tur(Icons.science_outlined, tr('Uyuşturucu madde olduğu değerlendirilen madde'), {
        DelilAlani.adet: tr('Paket / parça sayısı'),
        DelilAlani.renk: tr('Renk ve görünüş (toz, bitki, hap)'),
        DelilAlani.olcu: tr('Brüt ve net ağırlık (gram)'),
        DelilAlani.ozellik: tr('Ambalaj biçimi, ön test sonucu'),
      }),
      _Tur(Icons.payments_outlined, tr('Nakit para'), {
        DelilAlani.adet: tr('Toplam tutar (ör. 3.500 TL)'),
        DelilAlani.seri: tr('Sahtelik şüphesi varsa banknot seri numaraları'),
        DelilAlani.ozellik: tr('Kupürler: 17 adet 200 TL, 2 adet 50 TL'),
      }),
      _Tur(Icons.diamond_outlined, tr('Takı'), {
        DelilAlani.renk: tr('Yalnız görünen renk: sarı renkli, beyaz renkli'),
        DelilAlani.ozellik: tr('Biçim, damga, taş. Ayar ve değer yazılmaz, uzman belirler'),
      }),
      _Tur(Icons.directions_car_outlined, tr('Araç'), {
        DelilAlani.model: tr('Model ve model yılı'),
        DelilAlani.seri: tr('Plaka, şase ve motor no'),
        DelilAlani.ozellik: tr('Hasar, kilometre, anahtar'),
      }),
      _Tur(Icons.description_outlined, tr('Belge / evrak'), {
        DelilAlani.adet: tr('Kaç adet, kaç sayfa'),
        DelilAlani.seri: tr('Belge numarası'),
        DelilAlani.ozellik: tr('Kimin adına, tarih, imza, mühür'),
      }),
      _Tur(Icons.checkroom_rounded, tr('Giysi'), {
        DelilAlani.olcu: tr('Beden ya da numara'),
        DelilAlani.ozellik: tr('Leke, yırtık; yeri ve boyu'),
      }),
      _Tur(Icons.inventory_2_outlined, tr('Diğer eşya'), const {}),
    ];

const _basliklar = DelilAlani.values;

String _alanAdi(DelilAlani a) => switch (a) {
      DelilAlani.adet => tr('Adet'),
      DelilAlani.marka => tr('Marka'),
      DelilAlani.model => tr('Model'),
      DelilAlani.seri => tr('Seri no / IMEI'),
      DelilAlani.renk => tr('Renk'),
      DelilAlani.olcu => tr('Ölçü / ağırlık'),
      DelilAlani.ozellik => tr('Durumu ve ayırt edici özelliği'),
      DelilAlani.yer => tr('Nereden çıktı / bulunduğu yer'),
      DelilAlani.muhur => tr('Ambalaj ve mühür no'),
    };

/// Alanın altındaki delil kartları ve "Delil ekle" düğmesi.
class DelilDokumu extends StatelessWidget {
  final String alan;
  final TextEditingController ctrl;
  final VoidCallback onChanged;
  const DelilDokumu({super.key, required this.alan, required this.ctrl, required this.onChanged});

  void _yaz(DelilMetni m) {
    ctrl.text = m.metin;
    onChanged();
  }

  Future<void> _duzenle(BuildContext context, DelilMetni m, [int? i]) async {
    final d = await delilSor(context, i == null ? null : m.kayitlar[i]);
    if (d == null) return;
    _yaz(m.kayitlarla([...m.kayitlar]..replaceRange(i ?? m.kayitlar.length, i == null ? m.kayitlar.length : i + 1, [d])));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final m = DelilMetni.coz(ctrl.text);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (final (i, d) in m.kayitlar.indexed)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: SCard(
            key: ValueKey('delil-$alan-$i'),
            onTap: () => _duzenle(context, m, i),
            padding: const EdgeInsets.fromLTRB(12, 10, 4, 10),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              CircleAvatar(radius: 13, backgroundColor: c.btn, child: Text('${i + 1}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 12.5))),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(d.cins, style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, height: 1.3)),
                  const SizedBox(height: 6),
                  Wrap(spacing: 14, runSpacing: 4, children: [
                    for (final a in _basliklar)
                      if (d[a].isNotEmpty)
                        Text.rich(
                          TextSpan(children: [
                            TextSpan(text: '${_alanAdi(a)}: ', style: TextStyle(color: c.sub)),
                            TextSpan(text: d[a], style: TextStyle(color: c.ink, fontWeight: FontWeight.w700)),
                          ]),
                          style: const TextStyle(fontSize: 12.5, height: 1.35),
                        ),
                  ]),
                ]),
              ),
              IconButton(
                key: ValueKey('delil-sil-$alan-$i'),
                tooltip: tr('Sil'),
                onPressed: () => _yaz(m.kayitlarla([...m.kayitlar]..removeAt(i))),
                icon: Icon(Icons.delete_outline_rounded, color: c.sub),
              ),
            ]),
          ),
        ),
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: OutlinedButton.icon(
          key: ValueKey('delil-ekle-$alan'),
          style: OutlinedButton.styleFrom(foregroundColor: c.accInk, side: BorderSide(color: c.accInk)),
          onPressed: () => _duzenle(context, m),
          icon: const Icon(Icons.add_circle_outline_rounded),
          label: Text(tr('Delil / eşya ekle: marka, model, seri no, renk'), style: const TextStyle(fontWeight: FontWeight.w800)),
        ),
      ),
    ]);
  }
}

/// Delil bilgilerini soran pencere; kaydedilirse kayıt, vazgeçilirse null.
Future<DelilKaydi?> delilSor(BuildContext context, [DelilKaydi? eski]) => showModalBottomSheet<DelilKaydi>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      backgroundColor: context.c.card,
      builder: (_) => _DelilFormu(eski: eski),
    );

class _DelilFormu extends StatefulWidget {
  final DelilKaydi? eski;
  const _DelilFormu({this.eski});

  @override
  State<_DelilFormu> createState() => _DelilFormuState();
}

class _DelilFormuState extends State<_DelilFormu> {
  late final _cins = TextEditingController(text: widget.eski?.cins);
  late final _bilgi = {for (final a in _basliklar) a: TextEditingController(text: widget.eski?[a] ?? (a == DelilAlani.adet ? tr('1 adet') : ''))};
  late _Tur? _tur = _turler().where((t) => t.ad == widget.eski?.cins).firstOrNull;
  bool _eksik = false;

  @override
  void dispose() {
    _cins.dispose();
    for (final x in _bilgi.values) {
      x.dispose();
    }
    super.dispose();
  }

  void _kaydet() {
    if (_cins.text.trim().isEmpty) {
      setState(() => _eksik = true);
      return;
    }
    final b = {for (final e in _bilgi.entries) if (e.value.text.trim().isNotEmpty) e.key: e.value.text.trim()};
    // Yalnız cins yazılırsa satır düz yazıya karışmasın.
    if (b.isEmpty) b[DelilAlani.adet] = tr('1 adet');
    Navigator.of(context).pop(DelilKaydi(_cins.text.trim(), b));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: ListView(shrinkWrap: true, padding: const EdgeInsets.fromLTRB(20, 0, 20, 24), children: [
        Text(widget.eski == null ? tr('Delil / eşya ekle') : tr('Delili düzenle'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 19)),
        const SizedBox(height: 4),
        Text(tr('Türünü seç, gördüğünü yaz. Bilmediğin bilgi için "okunmuyor" ya da "yok" yaz; tahmin yazma.'), style: TextStyle(color: c.sub, fontSize: 13, height: 1.4)),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final t in _turler())
            ChoiceChip(
              avatar: Icon(t.ikon, size: 18, color: _tur?.ad == t.ad ? Colors.white : c.accInk),
              label: Text(t.ad),
              selected: _tur?.ad == t.ad,
              showCheckmark: false,
              selectedColor: c.btn,
              backgroundColor: c.card,
              side: BorderSide(color: _tur?.ad == t.ad ? c.btn : c.line),
              labelStyle: TextStyle(fontWeight: FontWeight.w700, color: _tur?.ad == t.ad ? Colors.white : c.ink),
              onSelected: (_) => setState(() {
                final once = _tur?.ad;
                _tur = t;
                if (_cins.text.trim().isEmpty || _cins.text == once) _cins.text = t.ipucu.isEmpty ? '' : t.ad;
              }),
            ),
        ]),
        const SizedBox(height: 14),
        TextField(
          key: const ValueKey('delil-cins'),
          controller: _cins,
          decoration: InputDecoration(labelText: tr('Cinsi (ne olduğu)'), errorText: _eksik ? tr('Eşyanın ne olduğunu yaz.') : null),
        ),
        for (final a in _basliklar) ...[
          const SizedBox(height: 10),
          TextField(
            key: ValueKey('delil-${a.name}'),
            controller: _bilgi[a],
            minLines: 1,
            maxLines: 3,
            decoration: InputDecoration(labelText: _alanAdi(a), helperText: _tur?.ipucu[a], helperMaxLines: 3),
          ),
        ],
        const SizedBox(height: 16),
        FilledButton.icon(
          key: const ValueKey('delil-kaydet'),
          style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14)),
          onPressed: _kaydet,
          icon: const Icon(Icons.check_rounded),
          label: Text(tr('Tutanağa yaz'), style: const TextStyle(fontWeight: FontWeight.w800)),
        ),
      ]),
    );
  }
}
