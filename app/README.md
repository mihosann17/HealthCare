# health_band(HC-Band アプリ)

自作ヘルスケア・ウェアラブル用のFlutterアプリ。[../docs/データ連携仕様.md](../docs/データ連携仕様.md) に準拠。

## 構成(仕様 §8)

```
lib/
  domain/records.dart          レコード型(仕様 §3 のバイナリ形式と1対1)
  device/device_gateway.dart   デバイス通信の抽象IF(仕様 §5 のシーケンス)
  device/mock_device_gateway.dart  実機の代わり。48時間分の生活データを決定的に生成
  data/db.dart                 driftによるSQLiteスキーマ(仕様 §9)
  data/repository.dart         同期・クエリ・睡眠判定(アクチグラフィ+心拍)
  ui/dashboard.dart            ダッシュボード(サマリ・心拍/体温/SpO2/歩数グラフ・睡眠カード)
  main.dart
```

実機到着後は `MockDeviceGateway` を `BleDeviceGateway`(flutter_blue_plus)に差し替える(フェーズ4-5)。

## 開発コマンド

```powershell
flutter pub get                              # 依存取得(Windowsは開発者モード必須)
dart run build_runner build --delete-conflicting-outputs   # driftコード生成(db.g.dart)
flutter test --coverage                      # テスト(coverage/lcov.info を生成)
dart run tool/check_coverage.dart            # ロジック層のファイル毎カバレッジ検証(80%未満で失敗)
flutter run -d chrome                        # ブラウザで実行
```

## Web実行用アセット

`web/sqlite3.wasm`(sqlite3.dartのGitHub releases)と `web/drift_worker.js`(driftのGitHub releases)を配置済み。driftをメジャー更新した場合は取り直すこと。

## 未着手(仕様 §10)

- 4-4: Supabase同期(スキーマは `uploaded` フラグで準備済み)
- 4-5: BleDeviceGateway(実機・仕様 §6 のGATT)
