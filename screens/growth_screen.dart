import 'package:flutter/material.dart';

import '../data/growth_data.dart';
import '../data/alert_data.dart';
import 'growth_history_screen.dart';

class GrowthScreen extends StatefulWidget {
  const GrowthScreen({super.key});

  @override
  State<GrowthScreen> createState() => _GrowthScreenState();
}

class _GrowthScreenState extends State<GrowthScreen> {
  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController weightController =
      TextEditingController();

  final TextEditingController heightController =
      TextEditingController();

  String result = "";

  void checkGrowth() {
    double weight =
        double.tryParse(weightController.text) ?? 0;

    double height =
        double.tryParse(heightController.text) ?? 0;

    String status;

    // Simple MVP SAM Logic
    if (weight < 8) {
      status = "⚠ Severe SAM";
    } else if (weight < 10) {
      status = "⚠ SAM";
    } else {
      status = "✅ Normal";
    }

    // Update UI
    setState(() {
      result = status;
    });

    // Save growth entry
    growthList.add({
      "name": nameController.text,
      "weight": weight,
      "height": height,
      "status": status,
    });

    // Save alert if child is at risk
    if (status != "✅ Normal") {
      alertList.add({
        "name": nameController.text,
        "status": status,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Growth Monitoring"),
        backgroundColor: Colors.green,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [

              // Child Name
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Child Name",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              // Weight
              TextField(
                controller: weightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Weight (kg)",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              // Height
              TextField(
                controller: heightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Height (cm)",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 30),

              // Check Status Button
              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  onPressed: checkGrowth,

                  child: const Text(
                    "Check Status",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // View Growth History Button
              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const GrowthHistoryScreen(),
                      ),
                    );
                  },

                  child: const Text(
                    "View Growth History",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Result
              Text(
                result,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}