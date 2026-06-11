import 'package:dartz/dartz.dart';
import 'package:task/core/error/failure.dart';
import 'package:task/core/usecase/base_usecase.dart';
import 'package:task/domain/entity/task.dart';
import 'package:task/domain/repository/base_task_repository.dart';

class GetAllTasksUsecase implements BaseUseCase<List<TaskEntity>> {
  GetAllTasksUsecase({required this.repository});
  final BaseTaskRepository repository;

  @override
  Future<Either<Failure, List<TaskEntity>>> call() async {
    return await repository.getAllTasks();
  }
}
