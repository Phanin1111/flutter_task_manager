import 'package:flutter/material.dart';
import 'package:flutter_task_manager/providers/task_provider.dart';
import 'package:flutter_task_manager/screens/home_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp( MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  ChangeNotifierProvider(
      create: (context) => TaskProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Task Manager',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF5B67F1),
          ),
        ),
        home: HomeScreen(),
      ),
    );
  }
}
