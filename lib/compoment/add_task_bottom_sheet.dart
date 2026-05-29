import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todolist_app/compoment/choose_time_dialog.dart';
import 'package:todolist_app/controller/todo_controller.dart';

import 'package:todolist_app/compoment/priority_dialog.dart';
import 'package:todolist_app/compoment/category_dialog.dart';

class AddTaskBottomSheet extends StatefulWidget {
  const AddTaskBottomSheet({super.key});

  @override
  State<AddTaskBottomSheet> createState() => _AddTaskBottomSheetState();
}

class _AddTaskBottomSheetState extends State<AddTaskBottomSheet> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final FocusNode _titleFocus = FocusNode();
  final TodoController _todoController = Get.find<TodoController>();
  int _selectedPriority = 1;
  int _selectedCategory = 0;
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _titleFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _titleFocus.dispose();
    super.dispose();
  }

  void _showTimeDialog() async {
    final result = await Get.dialog<DateTime>(const ChooseTimeDialog());
    if (result != null) {
      setState(() {
        _selectedDate = result;
      });
    }
  }

  void _showPriorityDialog() async {
    final result = await Get.dialog<int>(
      PriorityDialog(initialPriority: _selectedPriority),
    );
    if (result != null) {
      setState(() {
        _selectedPriority = result;
      });
    }
  }

  void _showCategoryDialog() async {
    final result = await Get.dialog<int>(
      CategoryDialog(selectedCategoryId: _selectedCategory),
    );
    if (result != null) {
      setState(() {
        _selectedCategory = result;
      });
    }
  }

  void _addTask() {
    final title = _titleController.text.trim();
    final description = _descriptionController.text.trim();

    if (title.isNotEmpty) {
      _todoController.addTodo(
        title,
        description,
        priority: _selectedPriority,
        category: _selectedCategory,
        taskDate: _selectedDate,
      );
      Get.back();
    } else {
      Get.snackbar(
        'Empty Title',
        'Please enter a task title.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.all(24.0),
        decoration: const BoxDecoration(
          color: Color(0xFF363636),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add Task',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _titleController,
              focusNode: _titleFocus,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Do math homework',
                hintStyle: const TextStyle(color: Colors.white54),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: const BorderSide(color: Color(0xFF979797)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: const BorderSide(color: Color(0xFF979797)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: const BorderSide(color: Colors.white),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descriptionController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Description',
                hintStyle: const TextStyle(color: Colors.white54),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: const BorderSide(color: Color(0xFF979797)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: const BorderSide(color: Color(0xFF979797)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: const BorderSide(color: Colors.white),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                IconButton(
                  onPressed: _showTimeDialog,
                  icon: Icon(
                    Icons.timer_outlined,
                    color: _selectedDate != null
                        ? const Color(0xFF8687E7)
                        : Colors.white70,
                  ),
                ),
                IconButton(
                  onPressed: _showCategoryDialog,
                  icon: Icon(
                    Icons.sell_outlined,
                    color: _selectedCategory > 0
                        ? const Color(0xFF8687E7)
                        : Colors.white70,
                  ),
                ),
                IconButton(
                  onPressed: _showPriorityDialog,
                  icon: Icon(
                    Icons.flag_outlined,
                    color: _selectedPriority > 1
                        ? const Color(0xFF8687E7)
                        : Colors.white70,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: _addTask,
                  icon: const Icon(
                    Icons.send_outlined,
                    color: Color(0xFF8687E7),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
