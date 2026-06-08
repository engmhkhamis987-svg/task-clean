import 'package:task/data/datasource/base_task_remote_datasource.dart';
import 'package:task/domain/entity/task.dart';
import 'package:task/domain/repository/base_task_repository.dart';

class TaskRepository extends BaseTaskRepository {
  TaskRepository(this.remoteDataSource);
  final BaseTaskRemoteDataSource remoteDataSource;

  @override
  Future<void> createTask({
    required String title,
    required String tag,
    required DateTime createdAt,
  }) async {
    await remoteDataSource.createTasks(title: title, tag: tag, createdAt: createdAt);
  }

  @override
  Future<List<Task>> getAllTasks() async {
    final response = await remoteDataSource.fetchAllTasks();
    return response;
  }
}
