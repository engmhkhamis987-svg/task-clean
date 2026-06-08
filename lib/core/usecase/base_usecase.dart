abstract class BaseUseCase<T> {
  const BaseUseCase();
  Future<T> call();
}

abstract class BaseUseCaseParams<T, Parameters> {
  const BaseUseCaseParams();
  Future<T> call(Parameters params);
}
