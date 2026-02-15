import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrition_client/nutrition_client.dart';
import '../../domain/usecases/todo_usecases.dart';

// --- State ---
abstract class TodoState extends Equatable {
  @override
  List<Object?> get props => [];
}

class TodoInitial extends TodoState {}

class TodoLoading extends TodoState {}

class TodoLoaded extends TodoState {
  final List<Todo> todos;
  TodoLoaded(this.todos);
  @override
  List<Object?> get props => [todos];
}

class TodoError extends TodoState {
  final String message;
  TodoError(this.message);
  @override
  List<Object?> get props => [message];
}

// --- Cubit ---
class TodoCubit extends Cubit<TodoState> {
  final GetTodos getTodosUseCase;
  final AddTodo addTodoUseCase;
  final UpdateTodo updateTodoUseCase;
  final DeleteTodo deleteTodoUseCase;

  TodoCubit({
    required this.getTodosUseCase,
    required this.addTodoUseCase,
    required this.updateTodoUseCase,
    required this.deleteTodoUseCase,
  }) : super(TodoInitial());

  Future<void> fetchTodos() async {
    emit(TodoLoading());
    try {
      final todos = await getTodosUseCase();
      // Sort: Starred first, then by ID descending
      todos.sort((a, b) {
        if (a.isStarred == true && b.isStarred != true) return -1;
        if (a.isStarred != true && b.isStarred == true) return 1;
        return (b.id ?? 0).compareTo(a.id ?? 0);
      });
      emit(TodoLoaded(todos));
    } catch (e) {
      emit(TodoError(e.toString()));
    }
  }

  Future<void> addTodo(String title) async {
    try {
      await addTodoUseCase(title: title);
      await fetchTodos();
    } catch (e) {
      emit(TodoError('Failed to add todo: $e'));
    }
  }

  Future<void> toggleComplete(Todo todo) async {
    try {
      final updatedTodo = todo.copyWith(
        completed: !todo.completed,
      );
      await updateTodoUseCase(updatedTodo);
      await fetchTodos();
    } catch (e) {
      emit(TodoError('Failed to update todo: $e'));
    }
  }

  Future<void> toggleStar(Todo todo) async {
    try {
      final updatedTodo = todo.copyWith(
        isStarred: !(todo.isStarred ?? false),
      );
      await updateTodoUseCase(updatedTodo);
      await fetchTodos();
    } catch (e) {
      emit(TodoError('Failed to update star: $e'));
    }
  }

  Future<void> deleteTodo(int id) async {
    try {
      await deleteTodoUseCase(id);
      await fetchTodos();
    } catch (e) {
      emit(TodoError('Failed to delete todo: $e'));
    }
  }
}
