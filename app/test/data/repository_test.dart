import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:health_band/data/db.dart';
import 'package:health_band/data/repository.dart';
import 'package:health_band/device/device_gateway.dart';
import 'package:health_band/domain/records.dart';

/// 固定バッチを返し、呼び出しを記録するフェイク(仕様 §5 のシーケンス検証用)
class _FakeDeviceGateway implements DeviceGateway {
  _FakeDeviceGateway(this.batch);

  SyncBatch batch;
  Object? fetchError;
  final status = const DeviceStatus(batteryPercent: 55, pendingRecords: 3, fwVersion: 'fake-1.0');

  final fetchSince = <int>[];
  final acks = <int>[];
  var disconnects = 0;

  @override
  Future<DeviceStatus> connect() async => status;

  @override
  Future<SyncBatch> fetchRecords({required int sinceTs}) async {
    fetchSince.add(sinceTs);
    if (fetchError != null) throw fetchError!;
    return batch;
  }

  @override
  Future<void> ackSync(int throughTs) async => acks.add(throughTs);

  @override
  Future<void> disconnect() async => disconnects++;
}

/// nowから遡って [pattern] 通りの活動量+心拍を持つバッチを作る。
/// pattern の各要素は (分数, 活動強度, 心拍bpm)。最後のレコードが約1分前になる。
SyncBatch _batchFromPattern(List<(int, int, int)> pattern) {
  final nowMin = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 60000;
  final total = pattern.fold(0, (a, p) => a + p.$1);
  var m = nowMin - total;
  final activity = <ActivityEpochSample>[];
  final hr = <HeartRateSample>[];
  for (final (minutes, intensity, bpm) in pattern) {
    for (var k = 0; k < minutes; k++, m++) {
      final ts = m * 60;
      activity.add(ActivityEpochSample(ts: ts, steps: intensity > 30 ? 40 : 0, intensity: intensity));
      hr.add(HeartRateSample(ts: ts, bpm: bpm, quality: 90));
    }
  }
  return SyncBatch(heartRate: hr, activity: activity);
}

void main() {
  late AppDb db;

  setUp(() => db = AppDb.forTesting(NativeDatabase.memory()));
  tearDown(() => db.close());

  group('syncFromDevice(仕様 §5 のシーケンス)', () {
    test('全種別を保存し、maxTsでACKし、次回はそこから差分取得する', () async {
      const batch = SyncBatch(
        heartRate: [HeartRateSample(ts: 60, bpm: 70, quality: 90)],
        spo2: [Spo2Sample(ts: 120, percent: 98, quality: 80)],
        skinTemp: [SkinTempSample(ts: 180, tempCenti: 3400)],
        activity: [ActivityEpochSample(ts: 240, steps: 10, intensity: 15)],
        events: [DeviceEventSample(ts: 300, kind: 1, value: 2)],
      );
      final gateway = _FakeDeviceGateway(batch);
      final repo = Repository(db, gateway);

      final result = await repo.syncFromDevice();

      expect(result.newRecords, 5);
      expect(result.status.batteryPercent, 55);
      expect((await db.select(db.heartRates).get()).length, 1);
      expect((await db.select(db.spo2Samples).get()).length, 1);
      expect((await db.select(db.skinTemps).get()).length, 1);
      expect((await db.select(db.activityEpochs).get()).length, 1);
      expect((await db.select(db.deviceEvents).get()).length, 1);

      // 保存完了後に maxTs でACKし、切断される
      expect(gateway.acks, [300]);
      expect(gateway.disconnects, 1);

      // 2回目は前回の maxTs を sinceTs に渡す(差分同期)
      await repo.syncFromDevice();
      expect(gateway.fetchSince, [0, 300]);
    });

    test('同一tsの再受信はUPSERTで上書きし重複しない(仕様 §5)', () async {
      final gateway = _FakeDeviceGateway(
        const SyncBatch(heartRate: [HeartRateSample(ts: 600, bpm: 70, quality: 90)]),
      );
      final repo = Repository(db, gateway);
      await repo.syncFromDevice();

      gateway.batch =
          const SyncBatch(heartRate: [HeartRateSample(ts: 600, bpm: 75, quality: 95)]);
      await repo.syncFromDevice();

      final rows = await db.select(db.heartRates).get();
      expect(rows.length, 1);
      expect(rows.single.bpm, 75);
    });

    test('空バッチではACK・状態更新をしない', () async {
      final gateway = _FakeDeviceGateway(const SyncBatch());
      final repo = Repository(db, gateway);

      final result = await repo.syncFromDevice();

      expect(result.newRecords, 0);
      expect(gateway.acks, isEmpty);
      expect(gateway.disconnects, 1);
      expect(await db.select(db.syncStates).get(), isEmpty);
    });

    test('取得に失敗しても必ず切断する', () async {
      final gateway = _FakeDeviceGateway(const SyncBatch())..fetchError = StateError('BLE切断');
      final repo = Repository(db, gateway);

      await expectLater(repo.syncFromDevice(), throwsStateError);
      expect(gateway.disconnects, 1);
      expect(gateway.acks, isEmpty);
    });
  });

  group('loadDashboard', () {
    test('直近24時間のレコードと今日の歩数・デバイス状態を返す', () async {
      final now = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;
      final batch = SyncBatch(
        heartRate: [
          HeartRateSample(ts: now - 25 * 3600, bpm: 60, quality: 90), // 24時間窓の外
          HeartRateSample(ts: now - 3600, bpm: 72, quality: 90),
        ],
        activity: [
          ActivityEpochSample(ts: now - 3600, steps: 120, intensity: 40),
          ActivityEpochSample(ts: now - 1800, steps: 80, intensity: 35),
        ],
      );
      final gateway = _FakeDeviceGateway(batch);
      final repo = Repository(db, gateway);
      await repo.syncFromDevice();

      final dash = await repo.loadDashboard();

      expect(dash.heartRate.map((r) => r.bpm), [72]); // 25時間前の分は含まない
      expect(dash.lastSleep, isNull);
      expect(dash.deviceStatus?.fwVersion, 'fake-1.0');

      // 今日の歩数 = ローカル日付の0時以降の合計
      final local = DateTime.now();
      final todayStart =
          DateTime(local.year, local.month, local.day).toUtc().millisecondsSinceEpoch ~/ 1000;
      final expected =
          batch.activity.where((a) => a.ts >= todayStart).fold(0, (s, a) => s + a.steps);
      expect(dash.todaySteps, expected);
    });

    test('同期前は deviceStatus が null', () async {
      final repo = Repository(db, _FakeDeviceGateway(const SyncBatch()));
      final dash = await repo.loadDashboard();
      expect(dash.deviceStatus, isNull);
    });
  });

  group('睡眠判定(プロジェクト仕様 §3.3: アクチグラフィ+心拍)', () {
    test('180分以上の低活動区間を睡眠とし、心拍で深い/浅いを分類する', () async {
      // 高活動60分 → 低活動300分(前半は低心拍=深い候補、後半はやや高い心拍) → 高活動60分
      final batch = _batchFromPattern([
        (60, 50, 80),
        (150, 0, 45),
        (150, 0, 55),
        (60, 50, 80),
      ]);
      final repo = Repository(db, _FakeDeviceGateway(batch));
      await repo.syncFromDevice();

      final sessions = await db.select(db.sleepSessions).get();
      expect(sessions.length, 1);
      final s = sessions.single;

      // 平滑化で両端が数分削れるため300分弱になる
      expect(s.totalMin, inInclusiveRange(280, 302));
      expect(s.deepMin + s.lightMin + s.awakeMin, s.totalMin);
      expect(s.deepMin, greaterThan(0));
      expect(s.lightMin, greaterThan(0));
      expect(s.endTs - s.startTs, (s.totalMin - 1) * 60);

      // ダッシュボードにも最新セッションとして出る
      final dash = await repo.loadDashboard();
      expect(dash.lastSleep?.startTs, s.startTs);
    });

    test('180分未満の低活動は睡眠にしない', () async {
      final batch = _batchFromPattern([
        (150, 50, 80),
        (100, 0, 50),
        (150, 50, 80),
      ]);
      final repo = Repository(db, _FakeDeviceGateway(batch));
      await repo.syncFromDevice();

      expect(await db.select(db.sleepSessions).get(), isEmpty);
    });

    test('20分未満の中断(夜中のトイレ等)は1つの睡眠に結合し覚醒として数える', () async {
      final batch = _batchFromPattern([
        (60, 50, 80),
        (200, 0, 45),
        (10, 50, 80), // 中断
        (150, 0, 55),
        (60, 50, 80),
      ]);
      final repo = Repository(db, _FakeDeviceGateway(batch));
      await repo.syncFromDevice();

      final sessions = await db.select(db.sleepSessions).get();
      expect(sessions.length, 1);
      expect(sessions.single.totalMin, greaterThan(300));
      expect(sessions.single.awakeMin, greaterThan(0));
    });

    test('範囲が重なる再計算では既存セッションを置き換える', () async {
      final batch = _batchFromPattern([
        (60, 50, 80),
        (150, 0, 45),
        (150, 0, 55),
        (60, 50, 80),
      ]);
      final gateway = _FakeDeviceGateway(batch);
      final repo = Repository(db, gateway);
      await repo.syncFromDevice();

      // 同じ夜のデータを再送しても2重にならない
      gateway.batch = batch;
      await repo.syncFromDevice();

      expect((await db.select(db.sleepSessions).get()).length, 1);
    });
  });
}
