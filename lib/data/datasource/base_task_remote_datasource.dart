import 'package:task/data/models/task_model.dart';

abstract class BaseTaskRemoteDataSource {
  Future<void> createTasks({
    required String title,
    required String tag,
    required DateTime createdAt,
  });

  Future<List<TaskModel>> fetchAllTasks();
}
