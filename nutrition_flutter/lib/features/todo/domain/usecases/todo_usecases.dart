import 'package:nutrition_client/nutrition_client.dart';
import '../repositories/todo_repository.dart';

class GetTodos {
  final TodoRepository repository;
  GetTodos(this.repository);

  Future<List<Todo>> call() async {
    return await repository.getTodos();
  }
}

class AddTodo {
  final TodoRepository repository;
  AddTodo(this.repository);

  Future<Todo> call({
    required String title,
    String? description,
    int? priority,
    String? category,
    List<String>? tags,
    DateTime? dueDate,
    String? color,
    DateTime? reminder,
  }) async {
    return await repository.addTodo(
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
}

class UpdateTodo {
  final TodoRepository repository;
  UpdateTodo(this.repository);

  Future<Todo> call(Todo todo) async {
    return await repository.updateTodo(todo);
  }
}

class DeleteTodo {
  final TodoRepository repository;
  DeleteTodo(this.repository);

  Future<void> call(int id) async {
    return await repository.deleteTodo(id);
  }
}
