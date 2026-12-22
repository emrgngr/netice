import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/guide.dart';
import 'package:netice_sinav/core/guide_content.g.dart';

/// Netice Kolluk rehber videoları: uygulamadaki liste ile üretilen bölümler aynı olmalı.
/// Kolluk derlemesinin dosya adları için: flutter test test/kolluk_rehber_video_test.dart --dart-define=NETICE_APP=kolluk
void main() {
  final senaryo = jsonDecode(File('../tool/sinav_video/senaryo_tr.json').readAsStringSync()) as Map;
  final uretilen = [for (final b in senaryo['kolluk_bolumler'] as List) (b as Map)['id'] as String];

  test('Yardım listesi üretilen bölümlerle aynı sırada', () {
    expect([for (final c in kollukGuideClips()) c.id], uretilen);
  });

  test('kılavuzdaki her video düğmesi var olan bir bölümü açar', () {
    final kullanilan = <String>{
      for (final s in kollukGuideSections()) ...[
        if (s.video != null) s.video!,
        for (final t in s.topics)
          if (t.video != null) t.video!,
      ],
    };
    expect(uretilen.toSet().containsAll(kullanilan), isTrue, reason: '$kullanilan');
    expect(kullanilan, uretilen.toSet(), reason: 'her bölümün kılavuzda bir düğmesi olmalı');
  });

  test('dosya adı: Kolluk derlemesi kendi videolarını açar', () {
    expect(GuideVideo.fileName('tr', 'baslarken', false), '${guideKolluk ? 'kolluk' : 'sinav'}_tr_baslarken_dikey.mp4');
    expect(GuideVideo.fileName('tr', GuideVideo.full, true), '${guideKolluk ? 'kolluk' : 'sinav'}_tr_rehber_yatay.mp4');
  });
}
