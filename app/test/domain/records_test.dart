import 'package:flutter_test/flutter_test.dart';
import 'package:health_band/domain/records.dart';

void main() {
  group('SkinTempSample', () {
    test('tempCenti(0.01℃単位)を celsius に変換する(仕様 §3)', () {
      const sample = SkinTempSample(ts: 0, tempCenti: 3421);
      expect(sample.celsius, closeTo(34.21, 1e-9));
    });
  });

  group('SyncBatch', () {
    test('totalCount は全種別レコード数の合計', () {
      const batch = SyncBatch(
        heartRate: [HeartRateSample(ts: 60, bpm: 70, quality: 90)],
        spo2: [Spo2Sample(ts: 120, percent: 98, quality: 80)],
        skinTemp: [SkinTempSample(ts: 180, tempCenti: 3400)],
        activity: [
          ActivityEpochSample(ts: 240, steps: 12, intensity: 20),
          ActivityEpochSample(ts: 300, steps: 0, intensity: 3),
        ],
        events: [DeviceEventSample(ts: 360, kind: 1, value: 0)],
      );
      expect(batch.totalCount, 6);
    });

    test('空バッチは totalCount=0・maxTs=0', () {
      const batch = SyncBatch();
      expect(batch.totalCount, 0);
      expect(batch.maxTs, 0);
    });

    test('maxTs は全種別を通した最大ts(仕様 §5 SyncComplete で返す値)', () {
      const batch = SyncBatch(
        heartRate: [HeartRateSample(ts: 100, bpm: 70, quality: 90)],
        spo2: [Spo2Sample(ts: 900, percent: 98, quality: 80)],
        skinTemp: [SkinTempSample(ts: 300, tempCenti: 3400)],
        activity: [ActivityEpochSample(ts: 500, steps: 0, intensity: 0)],
        events: [DeviceEventSample(ts: 700, kind: 2, value: 1)],
      );
      expect(batch.maxTs, 900);
    });
  });

  test('DeviceStatus はStatusキャラクタリスティックの内容を保持する(仕様 §6)', () {
    const status = DeviceStatus(batteryPercent: 68, pendingRecords: 12, fwVersion: '0.1.0');
    expect(status.batteryPercent, 68);
    expect(status.pendingRecords, 12);
    expect(status.fwVersion, '0.1.0');
  });
}
