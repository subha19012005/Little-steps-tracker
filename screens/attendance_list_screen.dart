import 'package:flutter/material.dart';
import '../data/attendance_data.dart';

class AttendanceListScreen extends StatelessWidget {
  const AttendanceListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance List"),
      ),

      body: attendanceList.isEmpty
          ? const Center(
              child: Text("No attendance marked"),
            )
          : Column(
              children: [

                // Present Count
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Text(
                    "Total Present: ${attendanceList.length}",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Expanded(
                  child: ListView.builder(
                    itemCount: attendanceList.length,
                    itemBuilder: (context, index) {
                      final student = attendanceList[index];

                      return Card(
                        margin: const EdgeInsets.all(10),
                        child: ListTile(
                          leading: const Icon(Icons.person),

                          title: Text(student["name"]),

                          subtitle: Text(
                            "ID: ${student["id"]}",
                          ),

                          trailing: Column(
                            mainAxisAlignment:
                                MainAxisAlignment.center,
                            children: [
                              Text(student["time"]),

                              Text(
                                student["date"],
                                style: const TextStyle(
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}