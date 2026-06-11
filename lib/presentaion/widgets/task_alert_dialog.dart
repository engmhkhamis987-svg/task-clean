import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/presentaion/cubit/task_cubit.dart';

class TaskAlertDialog extends StatelessWidget {
  TaskAlertDialog({super.key});
  final TextEditingController titleCont = TextEditingController();
  final TextEditingController tagCont = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Container(
        width: 300,
        color: Colors.transparent,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCont,
              decoration: InputDecoration(label: Text("title")),
            ),
            SizedBox(height: 20),
            TextField(
              controller: tagCont,
              decoration: InputDecoration(label: Text("tag")),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: Text('Cancel'),
            ),
            SizedBox(width: 20),
            TextButton(
              onPressed: () async {
                await context.read<TaskCubit>().createTask(
                  title: titleCont.text,
                  tag: tagCont.text,
                  createdAt: DateTime.now(),
                );

                Navigator.pop(context, true);
              },

              child: Text('Create'),
            ),
          ],
        ),
      ],
    );
  }
}
