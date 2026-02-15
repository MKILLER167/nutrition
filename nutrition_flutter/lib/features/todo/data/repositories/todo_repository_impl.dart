import 'package:nutrition_client/nutrition_client.dart';
import '../../domain/repositories/todo_repository.dart';

abstract class TodoRemoteDataSource {
  Future<List<Todo>> getTodos();
  Future<Todo> addTodo({
    required String title,
    String? description,
    int? priority,
    String? category,
    List<String>? tags,
    DateTime? dueDate,
    String? color,
    DateTime? reminder,
  });
  Future<Todo> updateTodo(Todo todo);
  Future<void> deleteTodo(int id);
}

class TodoRemoteDataSourceImpl implements TodoRemoteDataSource {
  final Client client;

  TodoRemoteDataSourceImpl({required this.client});

  @override
  Future<List<Todo>> getTodos() async {
    return await client.todo.getAllTodos();
  }

  @override
  Future<Todo> addTodo({
    required String title,
    String? description,
    int? priority,
    String? category,
    List<String>? tags,
    DateTime? dueDate,
    String? color,
    DateTime? reminder,
  }) async {
    return await client.todo.addTodo(
      title: title,
      description: description,
      priority: priority,
      category: category,
      tags: tags,
      dueDate: dueDate,
      color: color,
      reminder: reminder,
    );
  }

  @override
  Future<Todo> updateTodo(Todo todo) async {
    return await client.todo.updateTodo(todo);
  }

  @override
  Future<void> deleteTodo(int id) async {
    await client.todo.deleteTodo(id);
  }
}

class TodoRepositoryImpl implements TodoRepository {
  final TodoRemoteDataSource remoteDataSource;

  TodoRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Todo>> getTodos() => remoteDataSource.getTodos();

  @override
  Future<Todo> addTodo({
    required String title,
    String? description,
    int? priority,
    String? category,
    List<String>? tags,
    DateTime? dueDate,
    String? color,
    DateTime? reminder,
  }) {
    return remoteDataSource.addTodo(
      title: title,
      description: description,
      priority: priority,
      category: category,
      tags: tags,
      dueDate: dueDate,
      color: color,
      reminder: reminder,
    );
  }

  @override
  Future<Todo> updateTodo(Todo todo) => remoteDataSource.updateTodo(todo);

  @override
  Future<void> deleteTodo(int id) => remoteDataSource.deleteTodo(id);
}
