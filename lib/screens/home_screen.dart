import 'package:flutter/material.dart';
import 'package:flutter_task_manager/models/task_model.dart';
import 'package:flutter_task_manager/providers/task_provider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task Manager')),
      body: Consumer<TaskProvider>(
        builder: (context, taskProvider, child) {
          final tasks = taskProvider.tasks;
          if (tasks.isEmpty) {
            return const Center(child: Text('No tasks available.'));
          }
          return ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return ListTile(
                title: Text(task.title),
                subtitle: Text(task.priority),
                leading: Checkbox(
                  value: task.isCompleted,
                  onChanged: (_) {
                    taskProvider.toggleTask(task.id);
                  },
                ),
                trailing: IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () {
                    taskProvider.removeTask(task.id);
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final task = TaskModel(
            id: DateTime.now().toString(),
            title: 'Learn Flutter',
            description : 'Practice Provider',
            priority: 'High',
          );
          context.read<TaskProvider>().addTask(task);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
