import 'package:flutter/material.dart';

class AppConstants {
  // App Info
  static const String appName = 'Todo App';
  static const String appVersion = '1.0.0';

  // Colors
  static const Color primaryColor = Color(0xFF6366F1);
  static const Color secondaryColor = Color(0xFF8B5CF6);
  static const Color accentColor = Color(0xFF06B6D4);
  static const Color successColor = Color(0xFF10B981);
  static const Color warningColor = Color(0xFFF59E0B);
  static const Color errorColor = Color(0xFFEF4444);

  // Text Styles
  static const TextStyle titleLarge = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle titleMedium = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle titleSmall = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
  );

  // Spacing
  static const double spacingXSmall = 4.0;
  static const double spacingSmall = 8.0;
  static const double spacingMedium = 16.0;
  static const double spacingLarge = 24.0;
  static const double spacingXLarge = 32.0;

  // Border Radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;

  // Animation Durations
  static const Duration shortDuration = Duration(milliseconds: 200);
  static const Duration mediumDuration = Duration(milliseconds: 300);
  static const Duration longDuration = Duration(milliseconds: 500);

  // Database
  static const String databaseName = 'todo_database.db';
  static const int databaseVersion = 1;

  // Validation
  static const int maxTitleLength = 100;
  static const int maxDescriptionLength = 500;

  // Messages
  static const String emptyTodosMessage =
      'No todos yet. Create your first todo!';
  static const String noCompletedTodosMessage = 'No completed todos yet.';
  static const String noSearchResultsMessage = 'No todos match your search.';
  static const String deleteTodoConfirmation =
      'Are you sure you want to delete this todo?';
  static const String todoDeletedMessage = 'Todo deleted successfully';
  static const String todoCreatedMessage = 'Todo created successfully';
  static const String todoUpdatedMessage = 'Todo updated successfully';
}
