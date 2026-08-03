# CLAUDE.md

自作ヘルスケア・ウェアラブル(HC-Band)の開発リポジトリ。会話・コミットメッセージ・ドキュメントは日本語。

## 仕様書(必読)

- [docs/プロジェクト仕様.md](docs/プロジェクト仕様.md) — 全体仕様(要件・部品・ロードマップ)
- [docs/データ連携仕様.md](docs/データ連携仕様.md) — デバイス↔アプリ↔DB↔クラウド連携(BLE GATT・スキーマ)。デバイス/アプリ間の取り決めはすべてここに従い、変更する場合は仕様書も同じPRで更新する

## 開発ワークフロー

- **mainへの直接pushは禁止**(ブランチ保護で強制済み)。作業ブランチ → PR → CI(`flutter`ジョブ)グリーン → マージ
- **マージはユーザーが行う**。ClaudeはPR作成まで(CIグリーンを確認して報告し、マージはユーザーの判断に委ねる)
- CIは `.github/workflows/ci.yml`(`flutter analyze` + `flutter test`)
- PR作成は `gh pr create`(gh CLIは認証済み)

## コマンド(app/ ディレクトリで実行)

- Flutter SDK: `C:\Users\yokot\dev\flutter\bin`(新しいターミナルならPATH済み)
- 依存取得: `flutter pub get`
- driftコード生成(`lib/data/db.dart`変更後): `dart run build_runner build --delete-conflicting-outputs`
- 検証: `flutter analyze` / `flutter test`
- 実行: `flutter run -d chrome`、またはClaude Codeのプレビュー(`.claude/launch.json` の `web`)

## アプリ構成

`app/README.md` を参照。要点: デバイス通信は `DeviceGateway` 抽象の背後(現在はモック、実機到着後にBLE実装へ差し替え)。DBはdrift(SQLite)、Webではwasm実行(`web/sqlite3.wasm` + `web/drift_worker.js` が必要)。
