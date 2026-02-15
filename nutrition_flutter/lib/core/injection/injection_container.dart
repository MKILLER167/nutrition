import 'package:get_it/get_it.dart';
import 'package:nutrition_client/nutrition_client.dart';
import '../../features/todo/data/repositories/todo_repository_impl.dart';
import '../../features/todo/domain/repositories/todo_repository.dart';
import '../../features/todo/domain/usecases/todo_usecases.dart';
import '../../features/todo/presentation/cubit/todo_cubit.dart';

final sl = GetIt.instance; // sl = service locator

Future<void> init(Client client) async {
  // Features - Todo

  // Cubit
  sl.registerFactory(
    () => TodoCubit(
      getTodosUseCase: sl(),
      addTodoUseCase: sl(),
      updateTodoUseCase: sl(),
      deleteTodoUseCase: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetTodos(sl()));
  sl.registerLazySingleton(() => AddTodo(sl()));
  sl.registerLazySingleton(() => UpdateTodo(sl()));
  sl.registerLazySingleton(() => DeleteTodo(sl()));

  // Repository
  sl.registerLazySingleton<TodoRepository>(
    () => TodoRepositoryImpl(remoteDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<TodoRemoteDataSource>(
    () => TodoRemoteDataSourceImpl(client: sl()),
  );

  // External
  sl.registerLazySingleton(() => client);
}
