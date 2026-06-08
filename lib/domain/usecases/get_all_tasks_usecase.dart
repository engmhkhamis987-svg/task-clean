import 'package:task/core/usecase/base_usecase.dart';
import 'package:task/domain/entity/task.dart';
import 'package:task/domain/repository/base_task_repository.dart';

class GetAllTasksUsecase implements BaseUseCase<List<Task>> {
  GetAllTasksUsecase({required this.repository});
  final BaseTaskRepository repository;

  @override
  Future<List<Task>> call() async {
    return await repository.getAllTasks();
  }
}
