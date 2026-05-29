import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todolist_app/controller/todo_controller.dart';
import 'package:todolist_app/model/todo_model.dart';
import 'package:todolist_app/compoment/priority_dialog.dart';
import 'package:todolist_app/compoment/choose_time_dialog.dart';
import 'package:intl/intl.dart';

import 'package:todolist_app/compoment/category_dialog.dart';
import 'package:todolist_app/model/category_model.dart';

class TaskDetailScreen extends StatefulWidget {
  final TodoModel todo;
  const TaskDetailScreen({super.key, required this.todo});

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  final TodoController _todoController = Get.find<TodoController>();
  late TodoModel _todo;

  @override
  void initState() {
    super.initState();
    _todo = widget.todo;
    _titleController = TextEditingController(text: _todo.title);
    _descriptionController = TextEditingController(text: _todo.description);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _updateTask() {
    _todo.title = _titleController.text;
    _todo.description = _descriptionController.text;
    _todoController.updateTodo(_todo);
  }

  void _showPriorityDialog() async {
    final result = await Get.dialog<int>(
      PriorityDialog(initialPriority: _todo.priority),
    );
    if (result != null) {
      setState(() {
        _todo.priority = result;
      });
      _updateTask();
    }
  }

  void _showCategoryDialog() async {
    final result = await Get.dialog<int>(
      CategoryDialog(selectedCategoryId: _todo.category),
    );
    if (result != null) {
      setState(() {
        _todo.category = result;
      });
      _updateTask();
    }
  }

  void _showTimeDialog() async {
    final result = await Get.dialog<DateTime>(const ChooseTimeDialog());
    if (result != null) {
      setState(() {
        _todo.taskDate = result;
      });
      _updateTask();
    }
  }

  void _showStatusDialog() {
    Get.defaultDialog(
      backgroundColor: const Color(0xFF363636),
      title: 'Update Status',
      titleStyle: const TextStyle(color: Colors.white),
      middleText: 'Is this task completed?',
      middleTextStyle: const TextStyle(color: Colors.white70),
      textCancel: 'False',
      cancelTextColor: Colors.redAccent,
      textConfirm: 'True',
      confirmTextColor: Colors.white,
      buttonColor: const Color(0xFF8687E7),
      onCancel: () {
        setState(() {
          _todo.isDone = false;
        });
        _updateTask();
      },
      onConfirm: () {
        setState(() {
          _todo.isDone = true;
        });
        _updateTask();
        Get.back();
      },
    );
  }

  void _addSubTask() {
    final TextEditingController subTaskController = TextEditingController();
    Get.defaultDialog(
      backgroundColor: const Color(0xFF363636),
      title: 'Add Subtask',
      titleStyle: const TextStyle(color: Colors.white),
      content: TextField(
        controller: subTaskController,
        autofocus: true,
        style: const TextStyle(color: Colors.white),
        decoration: const InputDecoration(
          hintText: 'Enter subtask...',
          hintStyle: TextStyle(color: Colors.white54),
        ),
      ),
      textCancel: 'Cancel',
      cancelTextColor: const Color(0xFF8687E7),
      textConfirm: 'Add',
      confirmTextColor: Colors.white,
      buttonColor: const Color(0xFF8687E7),
      onCancel: () {},
      onConfirm: () {
        if (subTaskController.text.isNotEmpty) {
          setState(() {
            _todo.subTasks.add(SubTask(title: subTaskController.text));
          });
          _updateTask();
          Get.back();
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final category = categories.firstWhere(
      (element) => element.id == _todo.category,
      orElse: () => CategoryModel(
        id: 0,
        name: 'None',
        icon: Icons.category,
        color: Colors.white,
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.repeat, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: _showStatusDialog,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: _todo.isDone ? const Color(0xFF8687E7) : const Color(0xFF363636),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Text(
                      _todo.isDone ? 'Completed' : 'Pending',
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: _titleController,
                    style: const TextStyle(color: Colors.white, fontSize: 20),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Task Title',
                      hintStyle: TextStyle(color: Colors.white54),
                    ),
                    onChanged: (val) => _updateTask(),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    Get.defaultDialog(
                      backgroundColor: const Color(0xFF363636),
                      title: 'Edit Task',
                      titleStyle: const TextStyle(color: Colors.white),
                      middleText: 'Do you want to change this task?',
                      middleTextStyle: const TextStyle(color: Colors.white70),
                      textCancel: 'Cancel',
                      cancelTextColor: const Color(0xFF8687E7),
                      textConfirm: 'Confirm',
                      confirmTextColor: Colors.white,
                      buttonColor: const Color(0xFF8687E7),
                      onConfirm: () {
                        Get.back();
                        Get.snackbar(
                          'Edit Mode',
                          'You can now edit the task details.',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: const Color(0xFF363636),
                          colorText: Colors.white,
                        );
                      },
                    );
                  },
                  icon: const Icon(Icons.edit_outlined, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(left: 4), // Adjusted padding since circle is gone
              child: TextField(
                controller: _descriptionController,
                style: const TextStyle(color: Colors.white70, fontSize: 16),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Description',
                  hintStyle: TextStyle(color: Colors.white54),
                ),
                onChanged: (val) => _updateTask(),
              ),
            ),
            const SizedBox(height: 32),
            _buildInfoRow(
              icon: Icons.timer_outlined,
              label: 'Task Time :',
              value: _todo.taskDate != null
                  ? DateFormat('HH:mm').format(_todo.taskDate!)
                  : 'Not set',
              onTap: _showTimeDialog,
            ),
            const SizedBox(height: 16),
            _buildInfoRow(
              icon: Icons.sell_outlined,
              label: 'Task Category :',
              value: category.name,
              onTap: _showCategoryDialog,
            ),
            const SizedBox(height: 16),
            _buildInfoRow(
              icon: Icons.flag_outlined,
              label: 'Task Priority :',
              value: _todo.priority.toString(),
              onTap: _showPriorityDialog,
            ),
            const SizedBox(height: 32),
            const Text(
              'Subtasks',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...List.generate(_todo.subTasks.length, (index) {
              final subTask = _todo.subTasks[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          subTask.isDone = !subTask.isDone;
                        });
                        _updateTask();
                      },
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                          color: subTask.isDone
                              ? const Color(0xFF8687E7)
                              : Colors.transparent,
                        ),
                        child: subTask.isDone
                            ? const Icon(
                                Icons.check,
                                size: 14,
                                color: Colors.white,
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      subTask.title,
                      style: TextStyle(
                        color: Colors.white,
                        decoration: subTask.isDone
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                  ],
                ),
              );
            }),
            TextButton.icon(
              onPressed: _addSubTask,
              icon: const Icon(Icons.add, color: Color(0xFF8687E7)),
              label: const Text(
                'Add Subtask',
                style: TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 32),
            TextButton.icon(
              onPressed: () {
                _todoController.deleteTodo(_todo);
                Get.back();
              },
              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
              label: const Text(
                'Delete Task',
                style: TextStyle(color: Colors.redAccent),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(icon, color: Colors.white70),
            const SizedBox(width: 12),
            Text(label, style: const TextStyle(color: Colors.white)),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF363636),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(value, style: const TextStyle(color: Colors.white70)),
            ),
          ],
        ),
      ),
    );
  }
}
