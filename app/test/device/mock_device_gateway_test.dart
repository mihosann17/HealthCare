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

  test('connect はStatus(バッテリー・FW版数)を返す(仕様 §6)', () async {
    final gateway = MockDeviceGateway();
    final status = await gateway.connect();
    expect(status.batteryPercent, inInclusiveRange(0, 100));
    expect(status.fwVersion, isNotEmpty);
  });

  test('ackSync で受領tsが記録され、実機ならフラッシュ領域が解放される(仕様 §5)', () async {
    final gateway = MockDeviceGateway();
    await gateway.connect();
    final batch = await gateway.fetchRecords(sinceTs: 0);
    await gateway.ackSync(batch.maxTs);
    expect(gateway.ackedTs, batch.maxTs);
  });

  test('睡眠時間帯(23:30〜07:00)は歩数ゼロ・低心拍になる', () async {
    final gateway = MockDeviceGateway();
    await gateway.connect();
    final batch = await gateway.fetchRecords(sinceTs: 0);

    bool asleepAt(int ts) {
      final local = DateTime.fromMillisecondsSinceEpoch(ts * 1000, isUtc: true).toLocal();
      final minuteOfDay = local.hour * 60 + local.minute;
      return minuteOfDay >= 23 * 60 + 30 || minuteOfDay < 7 * 60;
    }

    final sleepSteps = [
      for (final a in batch.activity)
        if (asleepAt(a.ts)) a.steps,
    ];
    final sleepBpm = [
      for (final r in batch.heartRate)
        if (asleepAt(r.ts)) r.bpm,
    ];
    final dayBpm = [
      for (final r in batch.heartRate)
        if (!asleepAt(r.ts)) r.bpm,
    ];
    expect(sleepSteps, isNotEmpty);
    expect(sleepSteps.every((s) => s == 0), isTrue);

    // 平均心拍は睡眠中のほうが明確に低い
    final sleepAvg = sleepBpm.fold(0, (a, b) => a + b) / sleepBpm.length;
    final dayAvg = dayBpm.fold(0, (a, b) => a + b) / dayBpm.length;
    expect(sleepAvg, lessThan(dayAvg - 10));
  });

  test('未接続での fetchRecords はassertで弾く(仕様 §5: 接続してからRequestRecords)', () async {
    final gateway = MockDeviceGateway();
    await expectLater(gateway.fetchRecords(sinceTs: 0), throwsA(isA<AssertionError>()));

    // disconnect後も同様
    await gateway.connect();
    await gateway.disconnect();
    await expectLater(gateway.fetchRecords(sinceTs: 0), throwsA(isA<AssertionError>()));
  });
}
