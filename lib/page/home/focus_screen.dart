import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todolist_app/controller/todo_controller.dart';
import 'package:todolist_app/compoment/stat_card.dart';
import 'package:todolist_app/compoment/weekly_chart.dart';
import 'package:todolist_app/compoment/task_pie_chart.dart';

class FocusScreen extends StatelessWidget {
  const FocusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TodoController todoController = Get.find<TodoController>();

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Focus Mode', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Obx(() {
        final totalTasks = todoController.todos.length;
        final completedTasks = todoController.todos.where((t) => t.isDone).length;
        final incompleteTasks = totalTasks - completedTasks;

        if (totalTasks == 0) {
          return const Center(
            child: Text('No tasks to analyze', style: TextStyle(color: Colors.white54, fontSize: 18)),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Task Statistics',
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              TaskPieChart(
                totalTasks: totalTasks,
                completedTasks: completedTasks,
                incompleteTasks: incompleteTasks,
              ),
              const SizedBox(height: 48),
              StatCard(
                label: 'Total Tasks',
                value: totalTasks.toString(),
                color: Colors.white,
                icon: Icons.list,
              ),
              const SizedBox(height: 16),
              StatCard(
                label: 'Completed Tasks',
                value: completedTasks.toString(),
                color: const Color(0xFF8687E7),
                icon: Icons.check_circle,
              ),
              const SizedBox(height: 16),
              StatCard(
                label: 'Incomplete Tasks',
                value: incompleteTasks.toString(),
                color: Colors.redAccent,
                icon: Icons.pending,
              ),
              const SizedBox(height: 32),
              const Text(
                'Weekly Overview',
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const WeeklyChart(),
            ],
          ),
        );
      }),
    );
  }
}
