import 'package:dartz/dartz.dart';
import 'package:task/core/error/failure.dart';
import 'package:task/core/usecase/base_usecase.dart';
import 'package:task/domain/repository/base_task_repository.dart';

class CreateTaskUseCase implements BaseUseCaseParams<void, CreateTaskParameters> {
  CreateTaskUseCase({required this.repository});
  final BaseTaskRepository repository;

  @override
  Future<Either<Failure, void>> call(CreateTaskParameters params) async {
    return await repository.createTask(
      title: params.title,
      tag: params.tag,
      createdAt: params.createdAt,
    );
  }
}

class CreateTaskParameters {
  CreateTaskParameters({required this.title, required this.tag, required this.createdAt});
  final String title;
  final String tag;
  final DateTime createdAt;
}
