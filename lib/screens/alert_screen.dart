import 'package:flutter/material.dart';
import '../data/alert_data.dart';

class AlertScreen extends StatefulWidget {
  const AlertScreen({super.key});

  @override
  State<AlertScreen> createState() =>
      _AlertScreenState();
}

class _AlertScreenState
    extends State<AlertScreen> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Attention Needed"),
        backgroundColor: Colors.red,
      ),

      body: alertList.isEmpty

          ? const Center(
              child: Text(
                "No alerts found",
                style: TextStyle(fontSize: 18),
              ),
            )

          : ListView.builder(
              itemCount: alertList.length,

              itemBuilder: (context, index) {

                final child = alertList[index];

                return Card(
                  color: Colors.red.shade50,
                  margin: const EdgeInsets.all(10),

                  child: ListTile(
                    leading: const Icon(
                      Icons.warning,
                      color: Colors.red,
                    ),

                    title: Text(child["name"]),

                    trailing: Text(
                      child["status"],

                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}