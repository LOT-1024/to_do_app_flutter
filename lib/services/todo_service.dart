import '../models/todo.dart';
import 'database_helper.dart';

class TodoService {
  final DatabaseHelper _databaseHelper = DatabaseHelper();

  // Create a new todo
  Future<int> createTodo(String title, {String? description}) async {
    final todo = Todo(
      title: title,
      description: description,
      createdAt: DateTime.now(),
    );
    return await _databaseHelper.insertTodo(todo);
  }

  // Get all todos
  Future<List<Todo>> getAllTodos() async {
    return await _databaseHelper.getTodos();
  }

  // Get a specific todo
  Future<Todo?> getTodo(int id) async {
    return await _databaseHelper.getTodo(id);
  }

  // Update todo
  Future<int> updateTodo(Todo todo) async {
    final updatedTodo = todo.copyWith(updatedAt: DateTime.now());
    return await _databaseHelper.updateTodo(updatedTodo);
  }

  // Toggle todo completion status
  Future<int> toggleTodoCompletion(Todo todo) async {
    final updatedTodo = todo.copyWith(
      isCompleted: !todo.isCompleted,
      updatedAt: DateTime.now(),
    );
    return await _databaseHelper.updateTodo(updatedTodo);
  }

  // Delete a todo
  Future<int> deleteTodo(int id) async {
    return await _databaseHelper.deleteTodo(id);
  }

  // Get completed todos
  Future<List<Todo>> getCompletedTodos() async {
    return await _databaseHelper.getCompletedTodos();
  }

  // Get pending todos
  Future<List<Todo>> getPendingTodos() async {
    return await _databaseHelper.getPendingTodos();
  }

  // Search todos
  Future<List<Todo>> searchTodos(String query) async {
    return await _databaseHelper.searchTodos(query);
  }

  // Get todo statistics
  Future<Map<String, int>> getTodoStats() async {
    final allTodos = await getAllTodos();
    final completedCount = allTodos.where((todo) => todo.isCompleted).length;
    final pendingCount = allTodos.where((todo) => !todo.isCompleted).length;

    return {
      'total': allTodos.length,
      'completed': completedCount,
      'pending': pendingCount,
    };
  }
}
