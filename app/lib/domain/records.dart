/// データ連携仕様.md §3 のレコード型。
/// ts はすべて UTCエポック秒(デバイスのバイナリ形式と1対1対応)。
library;

class HeartRateSample {
  const HeartRateSample({required this.ts, required this.bpm, required this.quality});
  final int ts;
  final int bpm;

  /// 信頼度 0-100(装着状態・信号品質)。低い値は表示時に除外できる
  final int quality;
}

class Spo2Sample {
  const Spo2Sample({required this.ts, required this.percent, required this.quality});
  final int ts;
  final int percent;
  final int quality;
}

class SkinTempSample {
  const SkinTempSample({required this.ts, required this.tempCenti});
  final int ts;

  /// 0.01℃単位のint(仕様 §3)。例: 3421 = 34.21℃
  final int tempCenti;

  double get celsius => tempCenti / 100.0;
}

class ActivityEpochSample {
  const ActivityEpochSample({required this.ts, required this.steps, required this.intensity});
  final int ts;

  /// この1分間の歩数
  final int steps;

  /// この1分間の加速度変化量の積算(アクチグラフィのカウント値)。睡眠判定の主材料
  final int intensity;
}

class DeviceEventSample {
  const DeviceEventSample({required this.ts, required this.kind, required this.value});
  final int ts;
  final int kind;
  final int value;
}

/// Statusキャラクタリスティック(仕様 §6)の内容
class DeviceStatus {
  const DeviceStatus({
    required this.batteryPercent,
    required this.pendingRecords,
    required this.fwVersion,
  });
  final int batteryPercent;
  final int pendingRecords;
  final String fwVersion;
}

/// 1回の同期で受け取るレコードのまとまり
class SyncBatch {
  const SyncBatch({
    this.heartRate = const [],
    this.spo2 = const [],
    this.skinTemp = const [],
    this.activity = const [],
    this.events = const [],
  });

  final List<HeartRateSample> heartRate;
  final List<Spo2Sample> spo2;
  final List<SkinTempSample> skinTemp;
  final List<ActivityEpochSample> activity;
  final List<DeviceEventSample> events;

  int get totalCount =>
      heartRate.length + spo2.length + skinTemp.length + activity.length + events.length;

  /// SyncComplete(仕様 §5)で返す「ここまで受領」のタイムスタンプ
  int get maxTs => [
        for (final r in heartRate) r.ts,
        for (final r in spo2) r.ts,
        for (final r in skinTemp) r.ts,
        for (final r in activity) r.ts,
        for (final r in events) r.ts,
      ].fold(0, (a, b) => a > b ? a : b);
}
