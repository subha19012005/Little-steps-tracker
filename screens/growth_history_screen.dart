import 'package:flutter/material.dart';
import '../data/growth_data.dart';

class GrowthHistoryScreen extends StatelessWidget {
  const GrowthHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Growth History"),
        backgroundColor: Colors.green,
      ),

      body: growthList.isEmpty
          ? const Center(
              child: Text(
                "No growth records found",
              ),
            )
          : ListView.builder(
              itemCount: growthList.length,

              itemBuilder: (context, index) {
                final child = growthList[index];

                return Card(
                  margin: const EdgeInsets.all(10),

                  child: ListTile(
                    leading: const Icon(
                      Icons.child_care,
                      color: Colors.green,
                    ),

                    title: Text(child["name"]),

                    subtitle: Text(
                      "Weight: ${child["weight"]} kg\n"
                      "Height: ${child["height"]} cm",
                    ),

                    trailing: Text(
                      child["status"],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}