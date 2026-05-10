import 'package:flutter/material.dart';
import 'chart_screen.dart';
import 'qr_screen.dart';
import 'growth_screen.dart';
import 'attendance_list_screen.dart';
import 'alert_screen.dart';
import 'sync_screen.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Child Care MVP"),
        backgroundColor: Colors.blue,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // QR Attendance
            SizedBox(
              width: double.infinity,
              height: 60,

              child: ElevatedButton.icon(
                icon: const Icon(Icons.qr_code_scanner),

                label: const Text(
                  "Scan Attendance",
                  style: TextStyle(fontSize: 18),
                ),

                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const QRScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Growth Monitoring
            SizedBox(
              width: double.infinity,
              height: 60,

              child: ElevatedButton.icon(
                icon: const Icon(Icons.monitor_weight),

                label: const Text(
                  "Growth Monitoring",
                  style: TextStyle(fontSize: 18),
                ),

                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const GrowthScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Attendance List
            SizedBox(
              width: double.infinity,
              height: 60,

              child: ElevatedButton.icon(
                icon: const Icon(Icons.list_alt),

                label: const Text(
                  "Attendance List",
                  style: TextStyle(fontSize: 18),
                ),

                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const AttendanceListScreen(),
                    ),
                  );
                },
              ),
            ),
        const SizedBox(height: 20),

SizedBox(
  width: double.infinity,
  height: 60,

  child: ElevatedButton.icon(
    icon: const Icon(Icons.warning),

    label: const Text(
      "Attention Alerts",
      style: TextStyle(fontSize: 18),
    ),

    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const AlertScreen(),
        ),
      );
    },
  ),
),  
const SizedBox(height: 20),

SizedBox(
  width: double.infinity,
  height: 60,

  child: ElevatedButton.icon(
    icon: const Icon(Icons.show_chart),

    label: const Text(
      "Growth Chart",
      style: TextStyle(fontSize: 18),
    ),

    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const ChartScreen(),
        ),
      );
    },
  ),
),
ElevatedButton(
  onPressed: () {

    Navigator.push(
      context,

      MaterialPageRoute(
        builder: (_) =>
            const SyncScreen(),
      ),
    );
  },

  child: const Text("Offline Sync"),
),],
        ),
      ),
    );
  }
}