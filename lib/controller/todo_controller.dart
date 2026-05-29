import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todolist_app/model/todo_model.dart';
import 'package:uuid/uuid.dart';

class TodoController extends GetxController {
  static TodoController instance = Get.find();

  final String _boxName = 'todos';
  late Box<TodoModel> _todoBox;

  RxList<TodoModel> todos = <TodoModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _initHive();
  }

  Future<void> _initHive() async {
    _todoBox = await Hive.openBox<TodoModel>(_boxName);
    _loadTodos();
  }

  void _loadTodos() {
    todos.assignAll(_todoBox.values.toList());
    // Sort by createdAt descending
    todos.sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<void> addTodo(
    String title,
    String description, {
    int priority = 0,
    int category = 0,
    DateTime? taskDate,
  }) async {
    final todo = TodoModel(
      id: const Uuid().v4(),
      title: title,
      description: description,
      createdAt: DateTime.now(),
      isDone: false,
      priority: priority,
      category: category,
      taskDate: taskDate,
    );
    await _todoBox.add(todo);
    _loadTodos();
  }

  Future<void> updateTodo(TodoModel todo) async {
    final index = _todoBox.values.toList().indexWhere(
      (element) => element.id == todo.id,
    );
    if (index != -1) {
      await _todoBox.putAt(index, todo);
      _loadTodos();
    }
  }

  Future<void> toggleDone(TodoModel todo) async {
    todo.isDone = !todo.isDone;
    await updateTodo(todo);
  }

  Future<void> toggleSubTask(TodoModel todo, int subTaskIndex) async {
    todo.subTasks[subTaskIndex].isDone = !todo.subTasks[subTaskIndex].isDone;
    await updateTodo(todo);
  }

  Future<void> deleteTodo(TodoModel todo) async {
    final index = _todoBox.values.toList().indexWhere(
      (element) => element.id == todo.id,
    );
    if (index != -1) {
      await _todoBox.deleteAt(index);
      _loadTodos();
    }
  }
}
