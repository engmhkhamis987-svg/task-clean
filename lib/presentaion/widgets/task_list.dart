import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/presentaion/cubit/task_cubit.dart';
import 'package:task/presentaion/widgets/task_list_item.dart';

class TaskList extends StatelessWidget {
  const TaskList({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskCubit, TaskState>(
      builder: (BuildContext context, TaskState state) {
        if (state is GettingTasks) {
          return Center(child: CircularProgressIndicator());
        } else if (state is TaskLoaded) {
          if (state.tasks.isEmpty) {
            return const Center(child: Text('No tasks found'));
          }
          return ListView.builder(
            itemCount: state.tasks.length,
            itemBuilder: (context, index) => TaskListItem(task: state.tasks[index]),
          );
        } else if (state is TaskError) {
          return Center(child: Text(state.message));
        }

        return Container();
      },
    );
  }
}
