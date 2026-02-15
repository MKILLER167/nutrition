import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class TodoEndpoint extends Endpoint {
  // Get all todos
  Future<List<Todo>> getAllTodos(Session session) async {
    return await Todo.db.find(session);
  }

  // Add a new todo
  Future<Todo> addTodo(
    Session session, {
    required String title,
    String? description,
    int? priority,
    String? category,
    List<String>? tags,
    DateTime? dueDate,
    String? color,
    DateTime? reminder,
  }) async {
    var todo = Todo(
      title: title,
      description: description,
      completed: false,
      isStarred: false,
      createdAt: DateTime.now(),
      priority: priority,
      category: category,
      tags: tags,
      dueDate: dueDate,
      color: color,
      reminder: reminder,
    );
    return await Todo.db.insertRow(session, todo);
  }

  // Update a todo (generic update)
  Future<Todo> updateTodo(Session session, Todo todo) async {
    todo.updatedAt = DateTime.now();
    if (todo.completed && todo.completedAt == null) {
      todo.completedAt = DateTime.now();
    } else if (!todo.completed) {
      todo.completedAt = null;
    }
    return await Todo.db.updateRow(session, todo);
  }

  // Mark todo as complete (legacy helper, can be kept or removed if frontend uses updateTodo)
  Future<Todo> completeTodo(Session session, int id) async {
    var todo = await Todo.db.findById(session, id);
    if (todo == null) throw Exception('Todo not found');

    todo.completed = !todo.completed;
    todo.completedAt = todo.completed ? DateTime.now() : null;
    todo.updatedAt = DateTime.now();
    return await Todo.db.updateRow(session, todo);
  }

  // Delete a todo
  Future<void> deleteTodo(Session session, int id) async {
    await Todo.db.deleteWhere(session, where: (t) => t.id.equals(id));
  }
}
