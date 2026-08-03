import 'package:flutter/material.dart';

import 'data/db.dart';
import 'data/repository.dart';
import 'device/mock_device_gateway.dart';
import 'ui/dashboard.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final db = AppDb();
  // 実機到着後(フェーズ4-5)は MockDeviceGateway を BleDeviceGateway に差し替える
  final repository = Repository(db, MockDeviceGateway());
  runApp(HealthBandApp(repository: repository));
}

class HealthBandApp extends StatelessWidget {
  const HealthBandApp({super.key, required this.repository});
  final Repository repository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HC-Band',
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: DashboardPage(repository: repository),
    );
  }
}
