import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'db.g.dart';

// データ連携仕様.md §9 のSQLiteスキーマ。
// 全テーブル共通: ts = UTCエポック秒、uploaded = クラウド(Supabase)反映済みフラグ。

class HeartRates extends Table {
  IntColumn get ts => integer()();
  IntColumn get bpm => integer()();
  IntColumn get quality => integer()();
  BoolColumn get uploaded => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {ts};
}

@DataClassName('Spo2Record') // domain/records.dart の Spo2Sample と名前衝突するため明示
class Spo2Samples extends Table {
  IntColumn get ts => integer()();
  IntColumn get percent => integer()();
  IntColumn get quality => integer()();
  BoolColumn get uploaded => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {ts};
}

class SkinTemps extends Table {
  IntColumn get ts => integer()();

  /// 0.01℃単位(仕様 §3)
  IntColumn get tempCenti => integer()();
  BoolColumn get uploaded => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {ts};
}

class ActivityEpochs extends Table {
  IntColumn get ts => integer()();
  IntColumn get steps => integer()();
  IntColumn get intensity => integer()();
  BoolColumn get uploaded => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {ts};
}

class DeviceEvents extends Table {
  IntColumn get ts => integer()();
  IntColumn get kind => integer()();
  IntColumn get value => integer()();

  @override
  Set<Column> get primaryKey => {ts, kind};
}

/// アプリが活動量+心拍から計算する派生データ(仕様 §3: 睡眠判定はアプリ側)
class SleepSessions extends Table {
  IntColumn get startTs => integer()();
  IntColumn get endTs => integer()();
  IntColumn get totalMin => integer()();
  IntColumn get deepMin => integer()();
  IntColumn get lightMin => integer()();
  IntColumn get awakeMin => integer()();
  BoolColumn get uploaded => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {startTs};
}

/// 最終同期ts等のキー値ストア
class SyncStates extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

@DriftDatabase(tables: [
  HeartRates,
  Spo2Samples,
  SkinTemps,
  ActivityEpochs,
  DeviceEvents,
  SleepSessions,
  SyncStates,
])
class AppDb extends _$AppDb {
  AppDb() : super(_openConnection());

  AppDb.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'health_band',
      web: DriftWebOptions(
        // web/ 配下に配置(セットアップ手順はREADME参照)
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.js'),
      ),
    );
  }
}
