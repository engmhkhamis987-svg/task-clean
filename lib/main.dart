import 'package:flutter/material.dart';
import 'package:task/task_screen.dart';

void main() {
  runApp(const MyApp());
}
//mm
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const TaskScreen(),
    );
  }
}
