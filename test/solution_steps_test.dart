import 'package:flutter_test/flutter_test.dart';
import 'package:netice/ui/bank/question_card.dart';

void main() {
  test('Çözüm metni adım adım bölünür', () {
    expect(SolutionSteps.split('1) 25/100 = 1/4 2) 120 / 4 = 30 3) Cevap C'), ['25/100 = 1/4', '120 / 4 = 30', 'Cevap C']);
    expect(SolutionSteps.split('Adım 1: Verilenleri yaz. Adım 2: Böl.'), ['Verilenleri yaz.', 'Böl.']);
    expect(SolutionSteps.split('Birinci satır\nİkinci satır'), ['Birinci satır', 'İkinci satır']);
    expect(SolutionSteps.split('Tek cümlelik açıklama.'), isEmpty);
    expect(SolutionSteps.split('1923 yılında kuruldu.'), isEmpty);
  });
}
