import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../services/todo_service.dart';
import '../utils/constants.dart';

class AddEditTodoScreen extends StatefulWidget {
  final Todo? todo;

  const AddEditTodoScreen({super.key, this.todo});

  @override
  State<AddEditTodoScreen> createState() => _AddEditTodoScreenState();
}

class _AddEditTodoScreenState extends State<AddEditTodoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final TodoService _todoService = TodoService();

  bool _isLoading = false;
  bool get _isEditing => widget.todo != null;

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      _titleController.text = widget.todo!.title;
      _descriptionController.text = widget.todo!.description ?? '';
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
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

  Future<void> _saveTodo() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final title = _titleController.text.trim();
      final description = _descriptionController.text.trim();

      if (_isEditing) {
        // Update existing todo
        final updatedTodo = widget.todo!.copyWith(
          title: title,
          description: description.isEmpty ? null : description,
        );
        await _todoService.updateTodo(updatedTodo);
        _showSuccessSnackBar(AppConstants.todoUpdatedMessage);
      } else {
        // Create new todo
        await _todoService.createTodo(
          title,
          description: description.isEmpty ? null : description,
        );
        _showSuccessSnackBar(AppConstants.todoCreatedMessage);
      }

      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      _showErrorSnackBar('Error saving todo: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Todo' : 'Add Todo'),
        backgroundColor: AppConstants.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppConstants.primaryColor,
                ),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppConstants.spacingMedium),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Title field
                    Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppConstants.radiusMedium,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(
                          AppConstants.spacingMedium,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Title',
                              style: AppConstants.titleSmall.copyWith(
                                color: AppConstants.primaryColor,
                              ),
                            ),
                            const SizedBox(height: AppConstants.spacingSmall),
                            TextFormField(
                              controller: _titleController,
                              decoration: InputDecoration(
                                hintText: 'Enter todo title...',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppConstants.radiusSmall,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppConstants.radiusSmall,
                                  ),
                                  borderSide: const BorderSide(
                                    color: AppConstants.primaryColor,
                                    width: 2,
                                  ),
                                ),
                              ),
                              maxLength: AppConstants.maxTitleLength,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Please enter a title';
                                }
                                if (value.trim().length >
                                    AppConstants.maxTitleLength) {
                                  return 'Title must be less than ${AppConstants.maxTitleLength} characters';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: AppConstants.spacingMedium),

                    // Description field
                    Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppConstants.radiusMedium,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(
                          AppConstants.spacingMedium,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Description (Optional)',
                              style: AppConstants.titleSmall.copyWith(
                                color: AppConstants.primaryColor,
                              ),
                            ),
                            const SizedBox(height: AppConstants.spacingSmall),
                            TextFormField(
                              controller: _descriptionController,
                              decoration: InputDecoration(
                                hintText: 'Enter todo description...',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppConstants.radiusSmall,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppConstants.radiusSmall,
                                  ),
                                  borderSide: const BorderSide(
                                    color: AppConstants.primaryColor,
                                    width: 2,
                                  ),
                                ),
                              ),
                              maxLines: 5,
                              maxLength: AppConstants.maxDescriptionLength,
                              validator: (value) {
                                if (value != null &&
                                    value.trim().length >
                                        AppConstants.maxDescriptionLength) {
                                  return 'Description must be less than ${AppConstants.maxDescriptionLength} characters';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: AppConstants.spacingLarge),

                    // Save button
                    NeubrutalismButton(
                      onPressed: _saveTodo,
                      text: _isEditing ? 'Update Todo' : 'Create Todo',
                      backgroundColor: AppConstants.primaryColor,
                      textStyle: AppConstants.titleSmall.copyWith(
                        color: Colors.white,
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: AppConstants.spacingMedium,
                      ),
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(AppConstants.radiusMedium),
                        bottomLeft: Radius.circular(AppConstants.radiusMedium),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

class NeubrutalismButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final TextStyle? textStyle;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;
  final double? width;
  final double? height;

  const NeubrutalismButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.backgroundColor,
    this.textStyle,
    this.padding,
    this.borderRadius,
    this.width,
    this.height,
  });

  @override
  State<NeubrutalismButton> createState() => _NeubrutalismButtonState();
}

class _NeubrutalismButtonState extends State<NeubrutalismButton> {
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
            ? (Matrix4.translationValues(4, 4, 0))
            : Matrix4.identity(),
        height: widget.height ?? 60,
        width: widget.width,
        padding:
            widget.padding ??
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          borderRadius:
              widget.borderRadius ??
              const BorderRadius.only(
                topRight: Radius.circular(15),
                bottomLeft: Radius.circular(15),
              ),
          color: widget.backgroundColor,
          boxShadow: [
            isTapped == false
                ? const BoxShadow(color: Colors.black, offset: Offset(4, 4))
                : const BoxShadow(
                    color: Colors.black,
                    offset: Offset(0.5, 0.5),
                  ),
          ],
          border: Border.all(color: Colors.black, width: 2),
        ),
        child: Center(
          child: Text(
            widget.text,
            style:
                widget.textStyle ??
                const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
          ),
        ),
      ),
    );
  }
}
