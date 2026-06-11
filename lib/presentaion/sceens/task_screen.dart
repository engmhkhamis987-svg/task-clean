import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/presentaion/cubit/task_cubit.dart';
import 'package:task/presentaion/widgets/task_alert_dialog.dart';
import 'package:task/presentaion/widgets/task_list.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tasks',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 32),
        ),
      ),
      body: Padding(padding: const EdgeInsets.symmetric(horizontal: 10.0), child: const TaskList()),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {
          final bool result = await showDialog(
            context: context,
            builder: (context) => TaskAlertDialog(),
          );
          if (result) {
            context.read<TaskCubit>().getTasks();
          }
        },
      ),
    );
  }
}
