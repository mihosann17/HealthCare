import '../domain/records.dart';

/// デバイスとの通信の抽象インターフェース(データ連携仕様.md §8)。
///
/// 実機到着までは [MockDeviceGateway] で開発し、
/// フェーズ4-5で BleDeviceGateway(flutter_blue_plus実装)に差し替える。
/// メソッドの並びは仕様 §5 の同期シーケンスに対応する。
abstract class DeviceGateway {
  /// BLE接続 + SetTime(時刻補正) + Status読み取り
  Future<DeviceStatus> connect();

  /// RequestRecords: sinceTs より後の未送信レコードを全件取得
  Future<SyncBatch> fetchRecords({required int sinceTs});

  /// SyncComplete: throughTs まで受領したことをデバイスに通知(デバイスは領域解放)
  Future<void> ackSync(int throughTs);

  Future<void> disconnect();
}
