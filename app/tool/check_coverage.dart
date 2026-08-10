// ロジック層のファイル毎カバレッジ検証。
//
// 使い方(app/ ディレクトリで):
//   flutter test --coverage
//   dart run tool/check_coverage.dart
//
// lib/domain・lib/data・lib/device 配下の各ファイルについて、行カバレッジが
// しきい値(80%)を下回ると exit 1 でCIを落とす。テストが1行も触れていない
// ファイルは lcov.info に現れないため 0% として扱う。
import 'dart:io';

const threshold = 80.0;

/// 検証対象: ロジック層のディレクトリ
final _include = RegExp(r'^lib/(domain|data|device)/');

/// 除外: 生成コード・実装を持たない抽象IF・スキーマ宣言。
/// db.dart のテーブル定義はdriftのコード生成時にのみ使われ(実体は db.g.dart)、
/// 残りはWeb専用の接続設定でVMテストから実行できない
final _exclude = [
  RegExp(r'\.g\.dart$'),
  RegExp(r'^lib/device/device_gateway\.dart$'),
  RegExp(r'^lib/data/db\.dart$'),
];

void main(List<String> args) {
  final lcovPath = args.isNotEmpty ? args.first : 'coverage/lcov.info';
  final lcovFile = File(lcovPath);
  if (!lcovFile.existsSync()) {
    stderr.writeln('エラー: $lcovPath がない。先に `flutter test --coverage` を実行すること');
    exit(2);
  }

  // lcovをパース: SF: でファイル、DA:<行>,<実行回数> で行カバレッジ
  final hitLines = <String, int>{};
  final foundLines = <String, int>{};
  String? current;
  for (final line in lcovFile.readAsLinesSync()) {
    if (line.startsWith('SF:')) {
      current = line.substring(3).trim().replaceAll('\\', '/');
      hitLines.putIfAbsent(current, () => 0);
      foundLines.putIfAbsent(current, () => 0);
    } else if (line.startsWith('DA:') && current != null) {
      foundLines[current] = foundLines[current]! + 1;
      if (!line.endsWith(',0')) hitLines[current] = hitLines[current]! + 1;
    }
  }

  final targets = Directory('lib')
      .listSync(recursive: true)
      .whereType<File>()
      .map((f) => f.path.replaceAll('\\', '/'))
      .where((p) => p.endsWith('.dart'))
      .where((p) => _include.hasMatch(p))
      .where((p) => !_exclude.any((r) => r.hasMatch(p)))
      .toList()
    ..sort();

  var failed = false;
  stdout.writeln('ロジック層カバレッジ(しきい値 ${threshold.toStringAsFixed(0)}%):');
  for (final path in targets) {
    final found = foundLines[path] ?? 0;
    final hit = hitLines[path] ?? 0;
    // 実行可能行が0のファイル(宣言のみ)は合格扱い
    final pct = found == 0 && foundLines.containsKey(path) ? 100.0 : hit / (found == 0 ? 1 : found) * 100;
    final tested = foundLines.containsKey(path);
    final ok = tested && pct >= threshold;
    final label = tested ? '${pct.toStringAsFixed(1)}% ($hit/$found)' : '未テスト(0%)';
    stdout.writeln('  ${ok ? 'OK ' : 'NG '} $path  $label');
    if (!ok) failed = true;
  }

  if (failed) {
    stderr.writeln('\nエラー: カバレッジ${threshold.toStringAsFixed(0)}%未満のファイルがある');
    exit(1);
  }
  stdout.writeln('全ファイル合格');
}
