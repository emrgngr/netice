// Kesik metin denetimi: "…" ile ya da satır sınırıyla yarım kalan yazıları ve
// kutusuna sığmayıp alttan kırpılan yazıları bulur.
//   Denetim araçları KESIK=true ile çağırır; her bulgu "KESİK [yer] metin" ya da
//   "KIRPIK [yer] metin" olarak raporlanır.
import 'package:flutter/rendering.dart';

bool _widgetSpanVar(InlineSpan s) {
  var var_ = false;
  s.visitChildren((c) {
    if (c is PlaceholderSpan) var_ = true;
    return !var_;
  });
  return var_;
}

/// Ekrandaki tüm yazılardan kesilenleri [out]'a ekler.
void kesikTopla(String yer, List<String> out) {
  void ekle(String tur, RenderParagraph r) {
    final t = r.text.toPlainText().replaceAll(RegExp(r'\s+'), ' ').trim();
    final s = '$tur [$yer] $t';
    if (t.isNotEmpty && !out.contains(s)) out.add(s);
  }

  void gez(RenderObject r) {
    if (r is RenderParagraph && r.hasSize) {
      if (r.didExceedMaxLines) {
        ekle('KESİK', r);
      } else if (!r.softWrap && !_widgetSpanVar(r.text)) {
        // Alt satıra geçmeyen yazı (ör. AppBar başlığı) genişliğe sığmıyorsa sonu kesilir.
        if (r.getMaxIntrinsicWidth(double.infinity) > r.size.width + 1) ekle('KESİK', r);
      } else if (!_widgetSpanVar(r.text) && r.size.width > 0) {
        final tp = TextPainter(
          text: r.text,
          textAlign: r.textAlign,
          textDirection: r.textDirection,
          textScaler: r.textScaler,
          maxLines: r.maxLines,
          locale: r.locale,
          strutStyle: r.strutStyle,
          textWidthBasis: r.textWidthBasis,
          textHeightBehavior: r.textHeightBehavior,
        )..layout(maxWidth: r.size.width);
        if (tp.height > r.size.height + 2) ekle('KIRPIK', r);
        tp.dispose();
      }
    }
    r.visitChildren(gez);
  }

  for (final v in RendererBinding.instance.renderViews) {
    gez(v);
  }
}
