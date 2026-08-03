import 'package:drift/drift.dart';

import '../device/device_gateway.dart';
import '../domain/records.dart';
import 'db.dart';

class SyncResult {
  const SyncResult({required this.newRecords, required this.status});
  final int newRecords;
  final DeviceStatus status;
}

/// ダッシュボード1画面分のデータ
class DashboardData {
  const DashboardData({
    required this.heartRate,
    required this.spo2,
    required this.skinTemp,
    required this.activity,
    required this.lastSleep,
    required this.todaySteps,
    required this.deviceStatus,
  });

  final List<HeartRate> heartRate;
  final List<Spo2Record> spo2;
  final List<SkinTemp> skinTemp;
  final List<ActivityEpoch> activity;
  final SleepSession? lastSleep;
  final int todaySteps;
  final DeviceStatus? deviceStatus;
}

class Repository {
  Repository(this.db, this.gateway);

  final AppDb db;
  final DeviceGateway gateway;
  DeviceStatus? _lastStatus;

  static const _kLastSyncTs = 'last_sync_ts';

  // ---- 同期(データ連携仕様.md §5 のシーケンス) ----

  Future<SyncResult> syncFromDevice() async {
    final status = await gateway.connect();
    _lastStatus = status;
    try {
      final since = int.tryParse(await _getState(_kLastSyncTs) ?? '') ?? 0;
      final batch = await gateway.fetchRecords(sinceTs: since);
      if (batch.totalCount > 0) {
        // 保存が完了してからACKする(仕様 §5: アプリが落ちてもデバイス側に残る)
        await _saveBatch(batch);
        await gateway.ackSync(batch.maxTs);
        await _setState(_kLastSyncTs, batch.maxTs.toString());
        await _recomputeSleepSessions();
      }
      return SyncResult(newRecords: batch.totalCount, status: status);
    } finally {
      await gateway.disconnect();
    }
  }

  Future<void> _saveBatch(SyncBatch batch) async {
    // 同一ts再受信はUPSERT(仕様 §5)
    await db.batch((b) {
      b.insertAllOnConflictUpdate(
        db.heartRates,
        batch.heartRate
            .map((r) => HeartRatesCompanion.insert(ts: Value(r.ts), bpm: r.bpm, quality: r.quality)),
      );
      b.insertAllOnConflictUpdate(
        db.spo2Samples,
        batch.spo2
            .map((r) => Spo2SamplesCompanion.insert(ts: Value(r.ts), percent: r.percent, quality: r.quality)),
      );
      b.insertAllOnConflictUpdate(
        db.skinTemps,
        batch.skinTemp.map((r) => SkinTempsCompanion.insert(ts: Value(r.ts), tempCenti: r.tempCenti)),
      );
      b.insertAllOnConflictUpdate(
        db.activityEpochs,
        batch.activity.map((r) =>
            ActivityEpochsCompanion.insert(ts: Value(r.ts), steps: r.steps, intensity: r.intensity)),
      );
      b.insertAllOnConflictUpdate(
        db.deviceEvents,
        batch.events
            .map((r) => DeviceEventsCompanion.insert(ts: r.ts, kind: r.kind, value: r.value)),
      );
    });
  }

  Future<String?> _getState(String key) async {
    final row = await (db.select(db.syncStates)..where((t) => t.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<void> _setState(String key, String value) =>
      db.into(db.syncStates).insertOnConflictUpdate(SyncStatesCompanion.insert(key: key, value: value));

  // ---- 画面用クエリ ----

  Future<DashboardData> loadDashboard() async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;
    final from = now - 24 * 3600;
    final todayStart = _startOfLocalDayTs(DateTime.now());

    final hr = await (db.select(db.heartRates)
          ..where((t) => t.ts.isBetweenValues(from, now))
          ..orderBy([(t) => OrderingTerm.asc(t.ts)]))
        .get();
    final spo2 = await (db.select(db.spo2Samples)
          ..where((t) => t.ts.isBetweenValues(from, now))
          ..orderBy([(t) => OrderingTerm.asc(t.ts)]))
        .get();
    final temp = await (db.select(db.skinTemps)
          ..where((t) => t.ts.isBetweenValues(from, now))
          ..orderBy([(t) => OrderingTerm.asc(t.ts)]))
        .get();
    final activity = await (db.select(db.activityEpochs)
          ..where((t) => t.ts.isBetweenValues(from, now))
          ..orderBy([(t) => OrderingTerm.asc(t.ts)]))
        .get();
    final lastSleep = await (db.select(db.sleepSessions)
          ..orderBy([(t) => OrderingTerm.desc(t.startTs)])
          ..limit(1))
        .getSingleOrNull();

    final stepsSum = db.activityEpochs.steps.sum();
    final stepsQuery = db.selectOnly(db.activityEpochs)
      ..addColumns([stepsSum])
      ..where(db.activityEpochs.ts.isBiggerOrEqualValue(todayStart));
    final todaySteps = (await stepsQuery.getSingle()).read(stepsSum) ?? 0;

    return DashboardData(
      heartRate: hr,
      spo2: spo2,
      skinTemp: temp,
      activity: activity,
      lastSleep: lastSleep,
      todaySteps: todaySteps,
      deviceStatus: _lastStatus,
    );
  }

  int _startOfLocalDayTs(DateTime local) {
    final start = DateTime(local.year, local.month, local.day);
    return start.toUtc().millisecondsSinceEpoch ~/ 1000;
  }

  // ---- 睡眠判定(プロジェクト仕様 §3.3: アクチグラフィ + 心拍) ----
  //
  // 医療精度は狙わない簡易版:
  //  1. 各分の活動強度を前後5分の移動平均で平滑化
  //  2. 平滑強度が低い状態が180分以上続く区間を睡眠とみなす(20分未満の中断は結合)
  //  3. 睡眠内の各分を、覚醒(強度が高い)/深い(動きなし+心拍が下位25%)/浅い に分類

  static const _smoothWindowMin = 5;
  static const _asleepIntensityThreshold = 8.0;
  static const _awakeIntensityThreshold = 30;
  static const _minSessionMin = 180;
  static const _maxGapMin = 20;

  Future<void> _recomputeSleepSessions() async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;
    final from = now - 36 * 3600;

    final activity = await (db.select(db.activityEpochs)
          ..where((t) => t.ts.isBiggerOrEqualValue(from))
          ..orderBy([(t) => OrderingTerm.asc(t.ts)]))
        .get();
    if (activity.length < _minSessionMin) return;

    final hrRows = await (db.select(db.heartRates)..where((t) => t.ts.isBiggerOrEqualValue(from))).get();
    final hrByMin = {for (final r in hrRows) r.ts ~/ 60: r.bpm};

    // 1. 平滑化
    final minutes = [for (final a in activity) a.ts ~/ 60];
    final intensity = [for (final a in activity) a.intensity];
    final smoothed = List<double>.generate(intensity.length, (i) {
      final lo = (i - _smoothWindowMin).clamp(0, intensity.length - 1);
      final hi = (i + _smoothWindowMin).clamp(0, intensity.length - 1);
      var sum = 0;
      for (var j = lo; j <= hi; j++) {
        sum += intensity[j];
      }
      return sum / (hi - lo + 1);
    });

    // 2. 低強度区間を抽出 → 短いギャップを結合 → 180分以上のみ採用
    final runs = <(int, int)>[]; // (開始index, 終了index)
    int? runStart;
    for (var i = 0; i < smoothed.length; i++) {
      final low = smoothed[i] < _asleepIntensityThreshold;
      if (low && runStart == null) runStart = i;
      if ((!low || i == smoothed.length - 1) && runStart != null) {
        runs.add((runStart, low ? i : i - 1));
        runStart = null;
      }
    }
    final merged = <(int, int)>[];
    for (final run in runs) {
      if (merged.isNotEmpty && minutes[run.$1] - minutes[merged.last.$2] <= _maxGapMin) {
        merged[merged.length - 1] = (merged.last.$1, run.$2);
      } else {
        merged.add(run);
      }
    }
    final sessions = merged.where((r) => minutes[r.$2] - minutes[r.$1] >= _minSessionMin);

    // 3. ステージ分類して保存
    for (final (startIdx, endIdx) in sessions) {
      final hrsInSession = [
        for (var i = startIdx; i <= endIdx; i++)
          if (hrByMin.containsKey(minutes[i])) hrByMin[minutes[i]]!,
      ]..sort();
      final deepHrThreshold =
          hrsInSession.isEmpty ? 0 : hrsInSession[(hrsInSession.length * 0.25).floor()];

      var deep = 0, light = 0, awake = 0;
      for (var i = startIdx; i <= endIdx; i++) {
        final hr = hrByMin[minutes[i]];
        if (intensity[i] > _awakeIntensityThreshold) {
          awake++;
        } else if (smoothed[i] <= 1 && hr != null && hr <= deepHrThreshold) {
          deep++;
        } else {
          light++;
        }
      }

      final startTs = minutes[startIdx] * 60;
      final endTs = minutes[endIdx] * 60;
      // 同じ夜を範囲拡大で再計算した場合に置き換えるため、重なる既存セッションを削除
      await (db.delete(db.sleepSessions)
            ..where((t) => t.startTs.isSmallerOrEqualValue(endTs) & t.endTs.isBiggerOrEqualValue(startTs)))
          .go();
      await db.into(db.sleepSessions).insertOnConflictUpdate(SleepSessionsCompanion.insert(
            startTs: Value(startTs),
            endTs: endTs,
            totalMin: endIdx - startIdx + 1,
            deepMin: deep,
            lightMin: light,
            awakeMin: awake,
          ));
    }
  }
}
