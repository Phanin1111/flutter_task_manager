class TaskModel {
  final String title;
  final String id;
  final String description;
  final String priority;
  final bool isCompleted;

  TaskModel({
    required this.title,
    required this.id,
    required this.description,
    required this.priority,
   this.isCompleted = false,
  });
}
