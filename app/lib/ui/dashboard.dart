import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../data/repository.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key, required this.repository});
  final Repository repository;

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  DashboardData? _data;
  bool _syncing = false;

  @override
  void initState() {
    super.initState();
    _syncAndReload();
  }

  Future<void> _syncAndReload() async {
    setState(() => _syncing = true);
    String message;
    try {
      final result = await widget.repository.syncFromDevice();
      message = '同期完了: 新規${result.newRecords}件 / 電池${result.status.batteryPercent}%';
    } catch (e) {
      message = '同期エラー: $e';
    }
    final data = await widget.repository.loadDashboard();
    if (!mounted) return;
    setState(() {
      _data = data;
      _syncing = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final data = _data;
    return Scaffold(
      appBar: AppBar(
        title: const Text('HC-Band'),
        actions: [
          if (data?.deviceStatus != null)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Center(
                child: Row(children: [
                  const Icon(Icons.battery_5_bar, size: 18),
                  Text('${data!.deviceStatus!.batteryPercent}%'),
                ]),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _syncing ? null : _syncAndReload,
        icon: _syncing
            ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
            : const Icon(Icons.bluetooth),
        label: Text(_syncing ? '同期中…' : 'デバイスと同期'),
      ),
      body: data == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 88),
              children: [
                _SummaryRow(data: data),
                _ChartCard(
                  title: '心拍(24時間)',
                  unit: 'bpm',
                  child: _heartRateChart(data),
                ),
                _SleepCard(data: data),
                _ChartCard(
                  title: '皮膚温(24時間)',
                  unit: '℃ ※絶対値でなくトレンドを見る',
                  child: _tempChart(data),
                ),
                _ChartCard(
                  title: 'SpO2(24時間)',
                  unit: '%',
                  child: _spo2Chart(data),
                ),
                _ChartCard(
                  title: '歩数(1時間ごと)',
                  unit: '歩',
                  child: _stepsChart(data),
                ),
              ],
            ),
    );
  }

  // ---- チャート ----

  static const _lowQuality = 50; // これ未満のqualityは表示から除外(仕様 §3)

  int get _nowTs => DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;
  int get _fromTs => _nowTs - 24 * 3600;

  double _x(int ts) => (ts - _fromTs) / 3600.0; // 経過時間(時)

  /// 6時間おきに時刻ラベルを出す共通X軸
  AxisTitles get _timeAxis => AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          interval: 6,
          reservedSize: 28,
          getTitlesWidget: (v, meta) {
            final ts = _fromTs + (v * 3600).round();
            final local = DateTime.fromMillisecondsSinceEpoch(ts * 1000).toLocal();
            return Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(DateFormat('HH:mm').format(local), style: const TextStyle(fontSize: 11)),
            );
          },
        ),
      );

  LineChartData _lineChartBase(List<FlSpot> spots,
      {required double minY, required double maxY, required Color color, double? yInterval}) {
    return LineChartData(
      minX: 0,
      maxX: 24,
      minY: minY,
      maxY: maxY,
      lineBarsData: [
        LineChartBarData(
          spots: spots,
          isCurved: false,
          barWidth: 1.5,
          color: color,
          dotData: const FlDotData(show: false),
        ),
      ],
      titlesData: FlTitlesData(
        bottomTitles: _timeAxis,
        leftTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: true, reservedSize: 40, interval: yInterval),
        ),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      gridData: const FlGridData(show: true, drawVerticalLine: false),
      borderData: FlBorderData(show: false),
    );
  }

  Widget _heartRateChart(DashboardData data) {
    final spots = [
      for (final r in data.heartRate)
        if (r.quality >= _lowQuality) FlSpot(_x(r.ts), r.bpm.toDouble()),
    ];
    return LineChart(_lineChartBase(spots, minY: 40, maxY: 130, color: Colors.redAccent, yInterval: 20));
  }

  Widget _tempChart(DashboardData data) {
    final spots = [for (final r in data.skinTemp) FlSpot(_x(r.ts), r.tempCenti / 100.0)];
    return LineChart(_lineChartBase(spots, minY: 31, maxY: 36, color: Colors.orange, yInterval: 1));
  }

  Widget _spo2Chart(DashboardData data) {
    final spots = [
      for (final r in data.spo2)
        if (r.quality >= _lowQuality) FlSpot(_x(r.ts), r.percent.toDouble()),
    ];
    return LineChart(_lineChartBase(spots, minY: 90, maxY: 100, color: Colors.blue, yInterval: 2));
  }

  Widget _stepsChart(DashboardData data) {
    // 1時間ごとに集計
    final byHour = <int, int>{};
    for (final a in data.activity) {
      final hourIndex = (a.ts - _fromTs) ~/ 3600;
      byHour[hourIndex] = (byHour[hourIndex] ?? 0) + a.steps;
    }
    return BarChart(BarChartData(
      barGroups: [
        for (var h = 0; h < 24; h++)
          BarChartGroupData(x: h, barRods: [
            BarChartRodData(toY: (byHour[h] ?? 0).toDouble(), width: 8, color: Colors.teal),
          ]),
      ],
      titlesData: FlTitlesData(
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: 6,
            reservedSize: 28,
            getTitlesWidget: (v, meta) {
              final ts = _fromTs + v.round() * 3600;
              final local = DateTime.fromMillisecondsSinceEpoch(ts * 1000).toLocal();
              return Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(DateFormat('HH').format(local), style: const TextStyle(fontSize: 11)),
              );
            },
          ),
        ),
        leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40)),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      gridData: const FlGridData(show: true, drawVerticalLine: false),
      borderData: FlBorderData(show: false),
    ));
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.data});
  final DashboardData data;

  @override
  Widget build(BuildContext context) {
    final latestHr = data.heartRate.isEmpty ? '--' : data.heartRate.last.bpm.toString();
    final latestTemp =
        data.skinTemp.isEmpty ? '--' : (data.skinTemp.last.tempCenti / 100).toStringAsFixed(1);
    final latestSpo2 = data.spo2.isEmpty ? '--' : data.spo2.last.percent.toString();
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _StatChip(icon: Icons.favorite, color: Colors.redAccent, label: '心拍', value: '$latestHr bpm'),
        _StatChip(icon: Icons.thermostat, color: Colors.orange, label: '皮膚温', value: '$latestTemp ℃'),
        _StatChip(icon: Icons.water_drop, color: Colors.blue, label: 'SpO2', value: '$latestSpo2 %'),
        _StatChip(
            icon: Icons.directions_walk, color: Colors.teal, label: '今日の歩数', value: '${data.todaySteps}'),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.icon, required this.color, required this.label, required this.value});
  final IconData icon;
  final Color color;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.labelSmall),
                Text(value, style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SleepCard extends StatelessWidget {
  const _SleepCard({required this.data});
  final DashboardData data;

  @override
  Widget build(BuildContext context) {
    final sleep = data.lastSleep;
    if (sleep == null) {
      return const Card(
        child: ListTile(leading: Icon(Icons.bedtime), title: Text('睡眠'), subtitle: Text('データなし')),
      );
    }
    String fmt(int ts) =>
        DateFormat('HH:mm').format(DateTime.fromMillisecondsSinceEpoch(ts * 1000).toLocal());
    String hm(int min) => '${min ~/ 60}時間${min % 60}分';

    final total = sleep.totalMin;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              const Icon(Icons.bedtime, color: Colors.indigo),
              const SizedBox(width: 8),
              Text('睡眠  ${fmt(sleep.startTs)} 〜 ${fmt(sleep.endTs)}',
                  style: Theme.of(context).textTheme.titleMedium),
            ]),
            const SizedBox(height: 8),
            Text('合計 ${hm(total)}(深い ${hm(sleep.deepMin)} / 浅い ${hm(sleep.lightMin)} / 覚醒 ${hm(sleep.awakeMin)})'),
            const SizedBox(height: 8),
            // 割合バー
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: SizedBox(
                height: 10,
                child: Row(children: [
                  Expanded(flex: sleep.deepMin, child: Container(color: Colors.indigo)),
                  Expanded(flex: sleep.lightMin, child: Container(color: Colors.indigo.shade200)),
                  Expanded(flex: sleep.awakeMin, child: Container(color: Colors.amber.shade300)),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChartCard extends StatelessWidget {
  const _ChartCard({required this.title, required this.unit, required this.child});
  final String title;
  final String unit;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(top: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(width: 8),
                Text(unit, style: Theme.of(context).textTheme.labelSmall),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(height: 180, child: child),
          ],
        ),
      ),
    );
  }
}
