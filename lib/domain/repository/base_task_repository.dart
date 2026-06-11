import 'package:dartz/dartz.dart';
import 'package:task/core/error/failure.dart';
import 'package:task/domain/entity/task.dart';

abstract class BaseTaskRepository {
  Future<Either<Failure, void>> createTask({
    required String title,
    required String tag,
    required DateTime createdAt,
  });

  Future<Either<Failure, List<TaskEntity>>> getAllTasks();
}
