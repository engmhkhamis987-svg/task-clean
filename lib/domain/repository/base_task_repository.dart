import 'package:task/domain/entity/task.dart';

abstract class BaseTaskRepository {
  Future<void> createTask({
    required String title,
    required String tag,
    required DateTime createdAt,
  });

  Future<List<Task>> getAllTasks();
}
