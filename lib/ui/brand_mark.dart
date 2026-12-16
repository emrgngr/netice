import 'package:flutter/widgets.dart';

/// NETİCE marka işareti. Marka başvurusu sürdüğü için ™ (trademark).
/// Tescil belgesi gelince yalnız bu satırı '®' yapın; site için
/// tool/site/marka.py içindeki MARKA değişkenini de değiştirin.
/// Not: mağazalardaki uygulama adına işaret konmaz (mağaza kuralları).
const String kBrandMark = '™';

/// Marka işaretini yazının sağ üstüne küçük olarak koyan parça.
InlineSpan brandMarkSpan(TextStyle? style) {
  final size = (style?.fontSize ?? 14) * .42;
  return WidgetSpan(
    alignment: PlaceholderAlignment.top,
    child: Padding(
      padding: EdgeInsets.only(left: size * .15),
      child: Text(kBrandMark,
          style: (style ?? const TextStyle()).copyWith(fontSize: size, height: 1, letterSpacing: 0),
          textScaler: TextScaler.noScaling),
    ),
  );
}

/// "Netice" gibi marka adını marka işaretiyle birlikte yazar.
class BrandText extends StatelessWidget {
  const BrandText(this.text, {super.key, this.style, this.maxLines, this.softWrap, this.textAlign});
  final String text;
  final TextStyle? style;
  final int? maxLines;
  final bool? softWrap;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    final s = DefaultTextStyle.of(context).style.merge(style);
    return Text.rich(TextSpan(text: text, children: [brandMarkSpan(s)]),
        style: style, maxLines: maxLines, softWrap: softWrap, textAlign: textAlign);
  }
}
