import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../services/todo_service.dart';
import '../widgets/todo_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/loading_widget.dart';
import '../utils/constants.dart';
import 'add_edit_todo_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  final TodoService _todoService = TodoService();

  List<Todo> _searchResults = [];
  bool _isLoading = false;
  bool _hasSearched = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppConstants.errorColor,
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppConstants.successColor,
      ),
    );
  }

  Future<void> _searchTodos(String query) async {
    if (query.trim().isEmpty) {
      setState(() {
        _searchResults = [];
        _hasSearched = false;
      });
      return;
    }

    setState(() => _isLoading = true);

    try {
      final results = await _todoService.searchTodos(query.trim());
      setState(() {
        _searchResults = results;
        _hasSearched = true;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _hasSearched = true;
      });
      _showErrorSnackBar('Error searching todos: $e');
    }
  }

  Future<void> _toggleTodoCompletion(Todo todo) async {
    try {
      await _todoService.toggleTodoCompletion(todo);
      // Refresh search results
      _searchTodos(_searchController.text);
    } catch (e) {
      _showErrorSnackBar('Error updating todo: $e');
    }
  }

  Future<void> _deleteTodo(Todo todo) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Todo'),
        content: const Text(AppConstants.deleteTodoConfirmation),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Delete',
              style: TextStyle(color: AppConstants.errorColor),
            ),
          ),
        ],
      ),
    );

    if (shouldDelete == true) {
      try {
        await _todoService.deleteTodo(todo.id!);
        _showSuccessSnackBar(AppConstants.todoDeletedMessage);
        // Refresh search results
        _searchTodos(_searchController.text);
      } catch (e) {
        _showErrorSnackBar('Error deleting todo: $e');
      }
    }
  }

  void _navigateToEditTodo(Todo todo) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddEditTodoScreen(todo: todo)),
    ).then((_) {
      // Refresh search results after editing
      _searchTodos(_searchController.text);
    });
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _searchResults = [];
      _hasSearched = false;
    });
  }

  Widget _buildSearchResults() {
    if (_isLoading) {
      return const Expanded(
        child: LoadingWidget(message: 'Searching todos...'),
      );
    }

    if (!_hasSearched) {
      return const Expanded(
        child: EmptyState(
          message: 'Search for todos by title or description',
          icon: Icons.search,
        ),
      );
    }

    if (_searchResults.isEmpty) {
      return const Expanded(
        child: EmptyState(
          message: AppConstants.noSearchResultsMessage,
          icon: Icons.search_off,
        ),
      );
    }

    return Expanded(
      child: ListView.builder(
        itemCount: _searchResults.length,
        itemBuilder: (context, index) {
          final todo = _searchResults[index];
          return TodoCard(
            todo: todo,
            onToggle: () => _toggleTodoCompletion(todo),
            onDelete: () => _deleteTodo(todo),
            onEdit: () => _navigateToEditTodo(todo),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Todos'),
        backgroundColor: AppConstants.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search bar
          Container(
            padding: const EdgeInsets.all(AppConstants.spacingMedium),
            decoration: BoxDecoration(
              color: AppConstants.primaryColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              onChanged: _searchTodos,
              decoration: InputDecoration(
                hintText: 'Search todos...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        onPressed: _clearSearch,
                        icon: const Icon(Icons.clear),
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    AppConstants.radiusMedium,
                  ),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spacingMedium,
                  vertical: AppConstants.spacingSmall,
                ),
              ),
            ),
          ),

          // Search results
          _buildSearchResults(),
        ],
      ),
    );
  }
}
