import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../data/student_data.dart';
import '../data/attendance_data.dart';
import 'attendance_list_screen.dart';

class QRScreen extends StatefulWidget {
  const QRScreen({super.key});

  @override
  State<QRScreen> createState() => _QRScreenState();
}

class _QRScreenState extends State<QRScreen> {
  final MobileScannerController controller =
      MobileScannerController();

  String? lastScannedCode;
  bool isProcessing = false;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void onDetect(BarcodeCapture capture) async {
    final code = capture.barcodes.first.rawValue;

    if (code == null) return;

    // Prevent rapid duplicate scan
    if (isProcessing || lastScannedCode == code) return;

    isProcessing = true;
    lastScannedCode = code;

    await controller.stop();

    // Save attendance
    bool added = await markAttendance(code);

    if (!mounted) return;

    // Get student name
    String name = students[code] ?? "Unknown Student";

    // Show message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          added
              ? "$name marked present"
              : "Attendance already marked",
        ),
        backgroundColor:
            added ? Colors.green : Colors.orange,
      ),
    );

    // Wait before restarting scanner
    await Future.delayed(
      const Duration(seconds: 2),
    );

    await controller.start();

    // Allow next scan
    isProcessing = false;
  }

  Future<bool> markAttendance(String code) async {

    String name = students[code] ?? "Unknown Student";

    // Check duplicate attendance
    bool alreadyMarked = attendanceList.any(
      (student) => student["id"] == code,
    );

    // Already marked
    if (alreadyMarked) {
      return false;
    }

    // Save attendance
    attendanceList.add({
      "id": code,
      "name": name,
      "time": TimeOfDay.now().format(context),
      "date":
          "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}",
    });

    // Fake delay for MVP
    await Future.delayed(
      const Duration(milliseconds: 500),
    );

    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("QR Attendance (MVP)"),
        backgroundColor: Colors.blue,

        actions: [
          IconButton(
            icon: const Icon(Icons.list),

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
        ],
      ),

      body: MobileScanner(
        controller: controller,
        onDetect: onDetect,
      ),
    );
  }
}