import 'package:flutter/material.dart';
import 'package:flutter_task_manager/models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  final List<TaskModel> _tasks = [];
  List<TaskModel> get tasks => _tasks;

  void addTask(TaskModel task) {
    _tasks.add(task);
    notifyListeners();
  }

  void removeTask(String id) {
    _tasks.removeWhere((tasks) => id == tasks.id);
    notifyListeners();
  }

  void toggleTask(String id) {
    final taskIndex = _tasks.indexWhere((tasks) => id == tasks.id);
    if (taskIndex != -1) {
      final task = _tasks[taskIndex];
      _tasks[taskIndex] = TaskModel(
        id: task.id,
        title: task.title,
        description: task.description,
        priority: task.priority,
        isCompleted: !task.isCompleted,
      );
      notifyListeners();
    }
  }
}
