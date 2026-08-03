# healthCare — 自作ヘルスケア・ウェアラブル

身体情報(心拍・SpO2・皮膚温・活動量・睡眠)を取得するウェアラブルデバイスと、
そのデータを処理・表示するアプリを自作する個人プロジェクト。

| ディレクトリ | 内容 |
|---|---|
| [docs/プロジェクト仕様.md](docs/プロジェクト仕様.md) | プロジェクト全体の仕様書(要件・部品・ロードマップ) |
| [docs/データ連携仕様.md](docs/データ連携仕様.md) | デバイス↔アプリ↔DB↔クラウドのデータ連携仕様(BLE GATT・スキーマ) |
| [app/](app/) | Flutterアプリ(HC-Band ダッシュボード) |

ハードウェア: Seeed XIAO nRF52840 Sense + MAX30102 + MAX30205 + LiPo 250mAh

## 開発環境

- Flutter SDK 3.44.8(stable)。CIも同じ版に固定(`.github/workflows/ci.yml`)
- VSCodeでこのリポジトリを開くと、推奨拡張(Dart / Flutter)のインストールが提案される(`.vscode/extensions.json`)
- F5で「HC-Band (Chrome)」を選ぶとブラウザでデバッグ実行できる(`.vscode/launch.json`)
