import 'package:flutter_test/flutter_test.dart';
import 'package:netice/ui/bank/ai_questions_screen.dart' show splitAcrossNotes;

void main() {
  test('soru sayısı seçili notlara eşit bölünür', () {
    expect(splitAcrossNotes(20, 3), [7, 7, 6]);
    expect(splitAcrossNotes(10, 10), List.filled(10, 1));
    expect(splitAcrossNotes(2, 3), [1, 1, 0]);
    expect(splitAcrossNotes(5, 1), [5]);
    expect(splitAcrossNotes(5, 0), isEmpty);
  });
}
