import 'package:nutrition_client/nutrition_client.dart';

abstract class TodoRepository {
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
