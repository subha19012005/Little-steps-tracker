import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class ChartScreen extends StatelessWidget {
  const ChartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Growth Chart"),
        backgroundColor: Colors.blue,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: LineChart(
          LineChartData(

            // Grid lines
            gridData: FlGridData(show: true),

            // Border
            borderData: FlBorderData(show: true),

            // Titles
            titlesData: FlTitlesData(
              show: true,

              // Bottom titles
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,

                  getTitlesWidget: (value, meta) {
                    switch (value.toInt()) {
                      case 0:
                        return const Text("Mon");

                      case 1:
                        return const Text("Tue");

                      case 2:
                        return const Text("Wed");

                      case 3:
                        return const Text("Thu");
                    }

                    return const Text("");
                  },
                ),
              ),

              // Left titles
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                ),
              ),
            ),

            // Y Axis Range
            minY: 0,
            maxY: 12,

            // Line Data
            lineBarsData: [

              LineChartBarData(
                isCurved: true,

                barWidth: 4,

                dotData: FlDotData(
                  show: true,
                ),

                spots: const [
                  FlSpot(0, 6),
                  FlSpot(1, 7),
                  FlSpot(2, 8),
                  FlSpot(3, 9),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}