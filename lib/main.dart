import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'data/attendance_data.dart';
import 'data/growth_data.dart';
import 'data/alert_data.dart';
Future<void> main() async {

  // IMPORTANT
  WidgetsFlutterBinding.ensureInitialized();

  await loadAttendance();
  await loadGrowth();
  await loadAlerts();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Child Care MVP',

      home: const HomeScreen(),
    );
  }
}