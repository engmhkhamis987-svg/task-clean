import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:task/domain/entity/task.dart';

class TaskListItem extends StatelessWidget {
  final TaskEntity task;

  const TaskListItem({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        minVerticalPadding: 16,
        title: Text(task.title),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text(DateFormat('dd MMM y').format(task.createdAt)), Text(task.tag)],
          ),
        ),
      ),
    );
  }
}
