import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:task/data/datasource/base_task_remote_datasource.dart';
import 'package:task/data/datasource/task_remote_data_source.dart';
import 'package:task/data/repository/task_repository.dart';
import 'package:task/domain/repository/base_task_repository.dart';
import 'package:task/domain/usecases/create_task_usecase.dart';
import 'package:task/domain/usecases/get_all_tasks_usecase.dart';
import 'package:task/presentaion/cubit/task_cubit.dart';

final sl = GetIt.instance;

class ServiceLocator {
  void init() {
    //cubits
    sl.registerFactory(() => TaskCubit(sl(), sl()));

    //use cases
    sl.registerLazySingleton(() => CreateTaskUseCase(repository: sl()));
    sl.registerLazySingleton(() => GetAllTasksUsecase(repository: sl()));

    //Repositories
    sl.registerLazySingleton<BaseTaskRepository>(() => TaskRepository(sl()));

    //Data sources
    sl.registerLazySingleton<BaseTaskRemoteDataSource>(() => TaskRemoteDataSource(sl()));

    sl.registerLazySingleton<http.Client>(() => http.Client());
  }
}
