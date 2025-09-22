import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../services/todo_service.dart';
import '../widgets/todo_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/loading_widget.dart';
import '../utils/constants.dart';
import 'add_edit_todo_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final TodoService _todoService = TodoService();
  late TabController _tabController;

  List<Todo> _allTodos = [];
  List<Todo> _pendingTodos = [];
  List<Todo> _completedTodos = [];
  bool _isLoading = true;
  Map<String, int> _stats = {'total': 0, 'pending': 0, 'completed': 0};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadTodos();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadTodos() async {
    setState(() => _isLoading = true);

    try {
      final todos = await _todoService.getAllTodos();
      final pendingTodos = await _todoService.getPendingTodos();
      final completedTodos = await _todoService.getCompletedTodos();
      final stats = await _todoService.getTodoStats();

      setState(() {
        _allTodos = todos;
        _pendingTodos = pendingTodos;
        _completedTodos = completedTodos;
        _stats = stats;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      _showErrorSnackBar('Error loading todos: $e');
    }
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

  Future<void> _toggleTodoCompletion(Todo todo) async {
    try {
      await _todoService.toggleTodoCompletion(todo);
      _loadTodos();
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
        _loadTodos();
      } catch (e) {
        _showErrorSnackBar('Error deleting todo: $e');
      }
    }
  }

  void _navigateToAddTodo() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddEditTodoScreen()),
    ).then((_) => _loadTodos());
  }

  void _navigateToEditTodo(Todo todo) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddEditTodoScreen(todo: todo)),
    ).then((_) => _loadTodos());
  }

  void _navigateToSearch() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SearchScreen()),
    );
  }

  Widget _buildTodoList(List<Todo> todos) {
    if (todos.isEmpty) {
      return EmptyState(
        message: _tabController.index == 0
            ? AppConstants.emptyTodosMessage
            : _tabController.index == 1
            ? 'No pending todos'
            : AppConstants.noCompletedTodosMessage,
        icon: _tabController.index == 0
            ? Icons.task_alt
            : _tabController.index == 1
            ? Icons.pending_actions
            : Icons.check_circle_outline,
        actionText: _tabController.index != 2 ? 'Add Todo' : null,
        onAction: _tabController.index != 2 ? _navigateToAddTodo : null,
      );
    }

    return RefreshIndicator(
      onRefresh: _loadTodos,
      child: ListView.builder(
        itemCount: todos.length,
        itemBuilder: (context, index) {
          final todo = todos[index];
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

  Widget _buildStatsCard() {
    return Card(
      margin: const EdgeInsets.all(AppConstants.spacingMedium),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingMedium),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem(
              'Total',
              _stats['total']!,
              AppConstants.primaryColor,
            ),
            _buildStatItem(
              'Pending',
              _stats['pending']!,
              AppConstants.warningColor,
            ),
            _buildStatItem(
              'Completed',
              _stats['completed']!,
              AppConstants.successColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, int value, Color color) {
    return Column(
      children: [
        Text(
          value.toString(),
          style: AppConstants.titleLarge.copyWith(
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: AppConstants.bodyMedium.copyWith(color: Colors.grey[600]),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        backgroundColor: AppConstants.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: _navigateToSearch,
            icon: const Icon(Icons.search),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: 'All'),
            Tab(text: 'Pending'),
            Tab(text: 'Completed'),
          ],
        ),
      ),
      body: _isLoading
          ? const LoadingWidget(message: 'Loading todos...')
          : Column(
              children: [
                _buildStatsCard(),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildTodoList(_allTodos),
                      _buildTodoList(_pendingTodos),
                      _buildTodoList(_completedTodos),
                    ],
                  ),
                ),
              ],
            ),
      floatingActionButton: NeubrutalismFloatingButton(
        onPressed: _navigateToAddTodo,
        backgroundColor: AppConstants.primaryColor,
        icon: Icons.add,
      ),
    );
  }
}

class NeubrutalismFloatingButton extends StatefulWidget {
  final VoidCallback onPressed;
  final Color backgroundColor;
  final IconData icon;
  final double? size;

  const NeubrutalismFloatingButton({
    super.key,
    required this.onPressed,
    required this.backgroundColor,
    required this.icon,
    this.size,
  });

  @override
  State<NeubrutalismFloatingButton> createState() =>
      _NeubrutalismFloatingButtonState();
}

class _NeubrutalismFloatingButtonState
    extends State<NeubrutalismFloatingButton> {
  bool isTapped = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapUp: (_) {
        setState(() {
          isTapped = false;
        });
      },
      onTapDown: (_) {
        setState(() {
          isTapped = true;
        });
      },
      onTapCancel: () => setState(() => isTapped = false),
      onTap: widget.onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        transform: isTapped
            ? (Matrix4.translationValues(3, 3, 0))
            : Matrix4.identity(),
        width: widget.size ?? 56,
        height: widget.size ?? 56,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: widget.backgroundColor,
          boxShadow: [
            isTapped == false
                ? const BoxShadow(color: Colors.black, offset: Offset(4, 4))
                : const BoxShadow(color: Colors.black, offset: Offset(1, 1)),
          ],
          border: Border.all(color: Colors.black, width: 2),
        ),
        child: Center(child: Icon(widget.icon, color: Colors.white, size: 24)),
      ),
    );
  }
}
