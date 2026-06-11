import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/data/models/task_model.dart';
import 'package:task/domain/entity/task.dart';
import 'package:task/domain/usecases/create_task_usecase.dart';
import 'package:task/domain/usecases/get_all_tasks_usecase.dart';

part 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit(this.createTaskUseCase, this.getTasksUseCase) : super(TaskInitial());

  final CreateTaskUseCase createTaskUseCase;
  final GetAllTasksUsecase getTasksUseCase;

  Future<void> createTask({
    required String title,
    required String tag,
    required DateTime createdAt,
  }) async {
    emit(CreatingTask());
    final result = await createTaskUseCase(
      CreateTaskParameters(title: title, tag: tag, createdAt: createdAt),
    );
    result.fold((failure) => emit(TaskError(failure.message)), (success) => emit(TaskCreated()));
  }

  Future<void> getTasks() async {
    emit(GettingTasks());
    final result = await getTasksUseCase();
    result.fold((failure) => emit(TaskError(failure.message)), (tasks) => emit(TaskLoaded(tasks)));
  }
}
