import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class TaskPieChart extends StatelessWidget {
  final int totalTasks;
  final int completedTasks;
  final int incompleteTasks;

  const TaskPieChart({
    super.key,
    required this.totalTasks,
    required this.completedTasks,
    required this.incompleteTasks,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: Stack(
        children: [
          PieChart(
            PieChartData(
              sectionsSpace: 0,
              centerSpaceRadius: 70,
              sections: [
                PieChartSectionData(
                  value: completedTasks.toDouble(),
                  color: const Color(0xFF8687E7),
                  title: '${(completedTasks / totalTasks * 100).toStringAsFixed(0)}%',
                  radius: 30,
                  titleStyle: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                PieChartSectionData(
                  value: incompleteTasks.toDouble(),
                  color: Colors.redAccent,
                  title: '${(incompleteTasks / totalTasks * 100).toStringAsFixed(0)}%',
                  radius: 30,
                  titleStyle: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  totalTasks.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Total Tasks',
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
