import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/services/service_locator.dart';
import 'package:task/presentaion/cubit/task_cubit.dart';
import 'package:task/presentaion/sceens/task_screen.dart';

void main() {
  ServiceLocator().init();
  runApp(const MyApp());
}

//mm
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider<TaskCubit>(
      create: (context) => sl<TaskCubit>()..getTasks(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Task',
        theme: ThemeData(
          scaffoldBackgroundColor: const Color(0XFFd5CCFF),
          appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent, elevation: 0),
        ),
        home: const TaskScreen(),
      ),
    );
  }
}
