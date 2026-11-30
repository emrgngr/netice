import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/bank/note_split.dart';

BankNote note(String id, {String source = '', List<String> images = const [], NoteOrigin? origin}) =>
    BankNote(id: id, title: id, body: 'Metin $id', source: source, imageIds: images, origin: origin, created: DateTime(2026), updated: DateTime(2026));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('belge türü kaynaktan tahmin edilir, kaydedilmişse o kullanılır', () {
    expect(note('a', source: 'Hafta1.pdf').type, NoteOrigin.pdf);
    expect(note('b', source: 'ozet.DOCX').type, NoteOrigin.word);
    expect(note('c', source: 'liste.xlsx').type, NoteOrigin.excel);
    expect(note('d', images: ['g1']).type, NoteOrigin.photo);
    expect(note('e').type, NoteOrigin.written);
    expect(note('f', images: ['g1'], origin: NoteOrigin.written).type, NoteOrigin.written);
    final back = BankNote.fromJson(note('g', origin: NoteOrigin.pdf).copyWith(folderId: 'f1').toJson());
    expect(back.origin, NoteOrigin.pdf);
    expect(back.folderId, 'f1');
    expect(back.copyWith(clearFolder: true).folderId, isNull);
  });

  test('klasör açma, taşıma, çıkarma, silme ve kaydetme', () async {
    final dir = await Directory.systemTemp.createTemp('netice_klasor');
    final b = BankStore.forTest();
    await b.load(dir: dir);
    b.addNotes([note('n1'), note('n2'), note('n3')]);
    final h1 = b.addFolder('1. Hafta', FolderKind.notes);
    expect(b.addFolder('1. hafta ', FolderKind.notes).id, h1.id, reason: 'aynı adlı klasör yeniden açılmaz');
    final sq = b.addFolder('1. Hafta', FolderKind.questions);
    expect(sq.id, isNot(h1.id), reason: 'soru ve not klasörleri ayrı');
    b.moveNotes(['n1', 'n2'], h1.id);
    expect(b.countIn(h1), 2);
    b.moveNotes(['n2'], null);
    expect(b.countIn(h1), 1);

    // Açık klasöre yeni not girer.
    b.openNoteFolder = h1.id;
    b.upsertNote(note('n4'));
    expect(b.noteById('n4')!.folderId, h1.id);
    b.openNoteFolder = null;

    b.renameFolder(h1.id, 'Kuvvet ve Hareket');
    await b.save();
    final again = BankStore.forTest();
    await again.load(dir: dir);
    expect(again.foldersOf(FolderKind.notes).single.name, 'Kuvvet ve Hareket');
    expect(again.noteById('n1')!.folderId, h1.id);

    again.deleteFolder(h1.id);
    expect(again.notes.length, 4, reason: 'yalnız klasör silinince notlar kalır');
    expect(again.notes.every((n) => n.folderId == null), isTrue);

    final h2 = again.addFolder('Silinecek', FolderKind.notes);
    again.moveNotes(['n3'], h2.id);
    again.deleteFolder(h2.id, withItems: true);
    expect(again.noteById('n3'), isNull);
    // Silme işlemlerinin arka plandaki kaydı bitmeden klasör silinmesin.
    await again.save();
    await dir.delete(recursive: true);
  });

  test('uzun ders notu başlıklardan bölümlere ayrılır, kısa metin tek parça', () {
    expect(splitNoteText('Kısa not.').single.body, 'Kısa not.');
    final para = List.filled(12, 'Kuvvet bir cismin hareket durumunu değiştiren etkidir ve birimi Newton olarak ifade edilir.').join(' ');
    final text = [
      for (var u = 1; u <= 4; u++) ...['$u. ÜNİTE KUVVET', para, para, para],
    ].join('\n\n');
    final parts = splitNoteText(text);
    expect(parts.length, greaterThanOrEqualTo(4));
    expect(parts.every((p) => p.body.length <= noteSplitLimit), isTrue);
    expect(parts.first.title, '1. ÜNİTE KUVVET');
    // Hiçbir metin kaybolmaz.
    expect(parts.map((p) => p.body).join(' ').replaceAll(RegExp(r'\s+'), ' ').length,
        text.replaceAll(RegExp(r'\s+'), ' ').length);
  });

  test('paragrafsız çok uzun metin de sınır içinde bölünür', () {
    final text = List.filled(400, 'Bu bir cümledir.').join(' ');
    final parts = splitNoteText(text);
    expect(parts.length, greaterThan(1));
    expect(parts.every((p) => p.body.length <= noteSplitLimit), isTrue);
  });
}
