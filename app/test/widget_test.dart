import 'package:flutter_test/flutter_test.dart';
import 'package:health_band/device/mock_device_gateway.dart';

void main() {
  test('モックはバランスモードの頻度でレコードを生成する(仕様 §3)', () async {
    final gateway = MockDeviceGateway();
    await gateway.connect();
    final batch = await gateway.fetchRecords(sinceTs: 0);

    // 48時間分: 心拍・活動量は毎分、皮膚温は5分毎、SpO2は20分毎
    expect(batch.heartRate.length, greaterThan(47 * 60));
    expect(batch.activity.length, batch.heartRate.length);
    expect(batch.skinTemp.length, closeTo(batch.heartRate.length / 5, 2));
    expect(batch.spo2.length, closeTo(batch.heartRate.length / 20, 2));

    // 値が生理的な範囲に収まっている
    for (final r in batch.heartRate) {
      expect(r.bpm, inInclusiveRange(40, 130));
      expect(r.quality, inInclusiveRange(0, 100));
    }
    for (final r in batch.spo2) {
      expect(r.percent, inInclusiveRange(93, 100));
    }
    for (final r in batch.skinTemp) {
      expect(r.tempCenti, inInclusiveRange(3100, 3600));
    }
  });

  test('差分同期: sinceTs以降のレコードだけ返す(仕様 §5)', () async {
    final gateway = MockDeviceGateway();
    await gateway.connect();
    final full = await gateway.fetchRecords(sinceTs: 0);
    final since = full.maxTs - 3600; // 直近1時間だけ
    final delta = await gateway.fetchRecords(sinceTs: since);

    expect(delta.heartRate.length, lessThanOrEqualTo(60));
    expect(delta.heartRate.every((r) => r.ts > since), isTrue);

    // 同じ時刻には同じ値(決定的生成)
    final a = full.heartRate.last;
    final b = delta.heartRate.lastWhere((r) => r.ts == a.ts);
    expect(b.bpm, a.bpm);
  });
}
