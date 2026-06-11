import 'package:dartz/dartz.dart';
import 'package:task/core/error/failure.dart';

abstract class BaseUseCase<T> {
  const BaseUseCase();
  Future<Either<Failure, T>> call();
}

abstract class BaseUseCaseParams<T, Parameters> {
  const BaseUseCaseParams();
  Future<Either<Failure, T>> call(Parameters params);
}
