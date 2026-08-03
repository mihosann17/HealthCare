import 'dart:math' as math;

import '../domain/records.dart';
import 'device_gateway.dart';

/// 実機の代わりに「もっともらしい48時間分の生活データ」を生成するモック。
///
/// バランスモード(プロジェクト仕様 §3.1)と同じ頻度で生成する:
///   心拍 1回/分、活動量 1分エポック、皮膚温 1回/5分、SpO2 1回/20分
///
/// 生活パターン: 23:30就寝〜07:00起床。睡眠中は心拍低下(90分周期のゆらぎ)・
/// 動きほぼゼロ。日中は座位ベース+ときどき徒歩(歩数・強度・心拍が連動して上昇)。
/// 値は分インデックスのハッシュから決めるため、何度呼んでも同じ時刻には同じ値を返す。
class MockDeviceGateway implements DeviceGateway {
  bool _connected = false;
  int _ackedTs = 0;

  @override
  Future<DeviceStatus> connect() async {
    await Future<void>.delayed(const Duration(milliseconds: 300)); // BLE接続の雰囲気
    _connected = true;
    return const DeviceStatus(batteryPercent: 68, pendingRecords: 0, fwVersion: 'mock-0.1');
  }

  @override
  Future<SyncBatch> fetchRecords({required int sinceTs}) async {
    assert(_connected, '仕様 §5: 接続してから RequestRecords');
    final nowMin = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 60000;
    final startMin = math.max(sinceTs ~/ 60 + 1, nowMin - 48 * 60);

    final hr = <HeartRateSample>[];
    final spo2 = <Spo2Sample>[];
    final temp = <SkinTempSample>[];
    final activity = <ActivityEpochSample>[];

    for (var m = startMin; m < nowMin; m++) {
      final ts = m * 60;
      final v = _minuteValues(m);
      hr.add(HeartRateSample(ts: ts, bpm: v.bpm, quality: v.hrQuality));
      activity.add(ActivityEpochSample(ts: ts, steps: v.steps, intensity: v.intensity));
      if (m % 5 == 0) {
        temp.add(SkinTempSample(ts: ts, tempCenti: v.tempCenti));
      }
      if (m % 20 == 0) {
        spo2.add(Spo2Sample(ts: ts, percent: v.spo2, quality: v.hrQuality));
      }
    }
    return SyncBatch(heartRate: hr, spo2: spo2, skinTemp: temp, activity: activity);
  }

  @override
  Future<void> ackSync(int throughTs) async {
    _ackedTs = throughTs; // 実機ではここでデバイスがフラッシュ領域を解放する
  }

  @override
  Future<void> disconnect() async {
    _connected = false;
  }

  int get ackedTs => _ackedTs;

  // ---- 以下、データ生成 ----

  ({int bpm, int hrQuality, int steps, int intensity, int tempCenti, int spo2}) _minuteValues(
      int minuteIndex) {
    final local = DateTime.fromMillisecondsSinceEpoch(minuteIndex * 60000, isUtc: true).toLocal();
    final minuteOfDay = local.hour * 60 + local.minute;

    // 23:30〜07:00 を睡眠とする(日をまたぐ)
    final asleep = minuteOfDay >= 23 * 60 + 30 || minuteOfDay < 7 * 60;

    int bpm;
    int steps;
    int intensity;

    if (asleep) {
      // 睡眠中: ベース52bpm + 90分の睡眠サイクルでゆらぐ。動きは寝返り程度
      final minutesIntoNight = (minuteOfDay + 24 * 60 - (23 * 60 + 30)) % (24 * 60);
      final cycle = math.sin(2 * math.pi * minutesIntoNight / 90);
      bpm = (52 + 4 * cycle + 2 * _noise(minuteIndex, 1)).round();
      final turnover = _noise(minuteIndex, 2) > 0.95; // 寝返り
      intensity = turnover ? 10 + (10 * _noise(minuteIndex, 3)).round() : (3 * _noise(minuteIndex, 3)).round();
      steps = 0;
    } else {
      // 日中: 10分ブロック単位で「徒歩中」かどうかを決める(1日数回の散歩・移動)
      final block = minuteIndex ~/ 10;
      final walking = _noise(block, 4) > 0.85;
      if (walking) {
        steps = 60 + (50 * _noise(minuteIndex, 5)).round();
        intensity = 40 + (40 * _noise(minuteIndex, 6)).round();
        bpm = (95 + 15 * _noise(minuteIndex, 7)).round();
      } else {
        steps = _noise(minuteIndex, 5) > 0.8 ? (25 * _noise(minuteIndex, 8)).round() : 0;
        intensity = 5 + (15 * _noise(minuteIndex, 6)).round();
        bpm = (68 + 8 * _noise(minuteIndex, 7)).round();
      }
    }

    // 動きが激しいほどPPGの信号品質は落ちる(仕様 §3: quality)
    final hrQuality = (95 - intensity * 0.6 + 5 * _noise(minuteIndex, 9)).clamp(30, 100).round();

    // 皮膚温: 手首は睡眠中に高く(放熱)、日中は低め。ゆっくりしたドリフト+ノイズ
    final base = asleep ? 34.3 : 32.8;
    final drift = 0.3 * math.sin(2 * math.pi * minuteOfDay / (24 * 60));
    final tempCenti = ((base + drift + 0.2 * _noise(minuteIndex ~/ 5, 10)) * 100).round();

    // SpO2: 96-99%、夜間にたまに軽く下がる
    final dip = asleep && _noise(minuteIndex ~/ 20, 11) > 0.9 ? 2 : 0;
    final spo2 = (97 + 1.5 * _noise(minuteIndex ~/ 20, 12) - dip).clamp(93, 99).round();

    return (bpm: bpm, hrQuality: hrQuality, steps: steps, intensity: intensity, tempCenti: tempCenti, spo2: spo2);
  }

  /// 分インデックス+用途別saltから 0.0〜1.0 の決定的な疑似乱数を返す
  double _noise(int m, int salt) {
    var x = (m * 73856093) ^ (salt * 19349663);
    x = (x ^ (x >> 13)) * 1274126177;
    x &= 0x7fffffff;
    return x / 0x7fffffff;
  }
}
