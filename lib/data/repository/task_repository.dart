import 'package:dartz/dartz.dart';
import 'package:task/core/error/exception.dart';
import 'package:task/core/error/failure.dart';
import 'package:task/data/datasource/base_task_remote_datasource.dart';
import 'package:task/domain/entity/task.dart';
import 'package:task/domain/repository/base_task_repository.dart';

class TaskRepository extends BaseTaskRepository {
  TaskRepository(this.remoteDataSource);
  final BaseTaskRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, void>> createTask({
    required String title,
    required String tag,
    required DateTime createdAt,
  }) async {
    try {
      await remoteDataSource.createTasks(title: title, tag: tag, createdAt: createdAt);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.statusCode, e.message));
    }
  }

  @override
  Future<Either<Failure, List<TaskEntity>>> getAllTasks() async {
    try {
      final response = await remoteDataSource.fetchAllTasks();
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.statusCode, e.message));
    }
  }
}
