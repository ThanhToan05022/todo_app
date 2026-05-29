import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todolist_app/controller/todo_controller.dart';
import 'package:todolist_app/compoment/task_tile.dart';

class IndexScreen extends StatelessWidget {
  const IndexScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TodoController todoController = Get.find<TodoController>();

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.sort, color: Colors.white),
          onPressed: () {},
        ),
        title: const Text('Index', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 16,
              backgroundImage: AssetImage('assets/images/intro.png'),
              backgroundColor: Colors.grey,
            ),
          ),
        ],
      ),
      body: Obx(() {
        if (todoController.todos.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/intro.png',
                  width: 200,
                  height: 200,
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.checklist,
                    size: 100,
                    color: Colors.white54,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'What do you want to do today?',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Tap + to add your tasks',
                  style: TextStyle(color: Colors.white54, fontSize: 16),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: todoController.todos.length,
          itemBuilder: (context, index) {
            final todo = todoController.todos[index];
            return TaskTile(
              todo: todo,
              onToggle: () => todoController.toggleDone(todo),
            );
          },
        );
      }),
    );
  }
}
