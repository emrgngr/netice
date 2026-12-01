import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/music.dart';

void main() {
  test('konum sırayla sorulur, yavaş yanıtta istek birikmez', () async {
    var inFlight = 0, maxInFlight = 0, calls = 0;
    final u = SerialPositionUpdater(
      interval: const Duration(milliseconds: 20),
      getPosition: () async {
        calls++;
        inFlight++;
        if (inFlight > maxInFlight) maxInFlight = inFlight;
        await Future<void>.delayed(const Duration(milliseconds: 100));
        inFlight--;
        return Duration(seconds: calls);
      },
    );
    final got = <Duration>[];
    final sub = u.positionStream.listen(got.add);
    u.start();
    u.start(); // ikinci başlatma ikinci döngü açmaz
    await Future<void>.delayed(const Duration(milliseconds: 650));
    u.stop();
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final after = calls;
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(maxInFlight, 1);
    expect(calls, inInclusiveRange(4, 6));
    expect(calls, after, reason: 'durunca sorulmaz');
    expect(got, isNotEmpty);
    await sub.cancel();
  });
}
