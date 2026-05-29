import 'package:hive/hive.dart';
part 'todo_model.g.dart';

@HiveType(typeId: 2)
class SubTask extends HiveObject {
  @HiveField(0)
  String title;
  @HiveField(1)
  bool isDone;

  SubTask({
    required this.title,
    this.isDone = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'isDone': isDone,
    };
  }

  factory SubTask.fromJson(Map<String, dynamic> json) {
    return SubTask(
      title: json['title'] as String? ?? '',
      isDone: json['isDone'] as bool? ?? false,
    );
  }
}

@HiveType(typeId: 0)
class TodoModel extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  String title;
  @HiveField(2)
  String description;
  @HiveField(3)
  bool isDone;
  @HiveField(4)
  final DateTime createdAt;
  @HiveField(5)
  int priority;
  @HiveField(6)
  int category;
  @HiveField(7)
  List<SubTask> subTasks;
  @HiveField(8)
  DateTime? taskDate;

  TodoModel({
    required this.id,
    required this.title,
    this.description = '',
    this.isDone = false,
    required this.createdAt,
    this.priority = 0,
    this.category = 0,
    List<SubTask>? subTasks,
    this.taskDate,
  }) : subTasks = subTasks ?? [];

  factory TodoModel.fromJson(Map<String, dynamic> json) {
    return TodoModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      isDone: json['isDone'] as bool? ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      priority: json['priority'] as int? ?? 0,
      category: json['category'] as int? ?? 0,
      subTasks: (json['subTasks'] as List?)
          ?.map((e) => SubTask.fromJson(e as Map<String, dynamic>))
          .toList(),
      taskDate: json['taskDate'] != null ? DateTime.parse(json['taskDate']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isDone': isDone,
      'createdAt': createdAt.toIso8601String(),
      'priority': priority,
      'category': category,
      'subTasks': subTasks.map((e) => e.toJson()).toList(),
      'taskDate': taskDate?.toIso8601String(),
    };
  }
}
