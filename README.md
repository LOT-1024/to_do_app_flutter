# 📝 Flutter Todo App with SQLite

A beautiful and feature-rich Todo application built with Flutter and SQLite for persistent local storage. This app demonstrates clean architecture, modern UI design, and comprehensive todo management functionality.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-07405E?style=for-the-badge&logo=sqlite&logoColor=white)

## ✨ Features

- 📱 **Modern UI Design** - Clean, intuitive Material Design interface
- 💾 **SQLite Database** - Persistent local storage for todos
- 🔍 **Search Functionality** - Find todos by title or description
- 📊 **Statistics Dashboard** - View total, pending, and completed todos
- 🏷️ **Category Tabs** - Organize todos by status (All/Pending/Completed)
- ⚡ **Real-time Updates** - Instant UI updates after operations
- 📅 **Smart Date Display** - Relative time formatting ("2 hours ago")
- ✅ **Form Validation** - Input validation with character limits
- 🎨 **Responsive Design** - Optimized for different screen sizes
- 🔄 **Pull to Refresh** - Refresh todo list with pull gesture

## 📁 Project Structure

```
lib/
├── main.dart                     # App entry point
├── models/
│   └── todo.dart                 # Todo data model
├── services/
│   ├── database_helper.dart      # SQLite database operations
│   └── todo_service.dart         # Business logic layer
├── screens/
│   ├── home_screen.dart          # Main screen with tabs
│   ├── add_edit_todo_screen.dart # Create/edit todos
│   └── search_screen.dart        # Search functionality
├── widgets/
│   ├── todo_card.dart            # Reusable todo item
│   ├── empty_state.dart          # Empty state display
│   └── loading_widget.dart       # Loading indicator
└── utils/
    ├── constants.dart            # App constants
    └── date_utils.dart           # Date utilities
```

## 📸 Screenshots

| Home Screen | Add Todo | Search |
|-------------|----------|--------|
| ![Home](home.png) | ![Add](add.png) | ![Search](search.png) |

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/flutter-todo-app.git
   cd flutter-todo-app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Dependencies

Add these dependencies to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  sqflite: ^2.3.0      # SQLite database
  path: ^1.8.3         # File path utilities  
  intl: ^0.18.1        # Date formatting
  cupertino_icons: ^1.0.2
```

## 🏗️ Architecture

The app follows **Clean Architecture** principles with clear separation of concerns:

### Data Layer
- **Models**: Plain Dart objects representing data structures
- **Database Helper**: SQLite operations and database management

### Business Layer  
- **Services**: Business logic and data manipulation
- **Utilities**: Helper functions and constants

### Presentation Layer
- **Screens**: UI screens and navigation
- **Widgets**: Reusable UI components

## 📱 App Functionality

### Home Screen
- **Tabbed Interface**: All, Pending, Completed todos
- **Statistics Card**: Visual overview of todo counts
- **Pull to Refresh**: Refresh todo list
- **Floating Action Button**: Quick add new todo

### Todo Management
- **Create**: Add new todos with title and description
- **Read**: View all todos in organized lists
- **Update**: Edit existing todos and toggle completion
- **Delete**: Remove todos with confirmation dialog

### Search & Filter
- **Real-time Search**: Search as you type
- **Multiple Fields**: Search in both title and description
- **No Results State**: Friendly empty state for no matches

### Database Features
- **Automatic Schema**: Database and tables created automatically
- **CRUD Operations**: Full Create, Read, Update, Delete support
- **Data Persistence**: All data saved locally on device
- **Query Optimization**: Efficient database queries with indexing

## 🔧 Customization

### Themes & Colors
Modify colors in `lib/utils/constants.dart`:

```dart
static const Color primaryColor = Color(0xFF6366F1);
static const Color secondaryColor = Color(0xFF8B5CF6);
static const Color accentColor = Color(0xFF06B6D4);
```

### Database Schema
Extend the Todo model in `lib/models/todo.dart`:

```dart
class Todo {
  final int? id;
  final String title;
  final String? description;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime? updatedAt;
  // Add your custom fields here
}
```

### UI Components
All reusable widgets are in `lib/widgets/` for easy customization.

## 🧪 Testing

Run tests with:
```bash
flutter test
```

Create test files in the `test/` directory following Flutter testing conventions.

## 📦 Building for Release

### Android APK
```bash
flutter build apk --release
```

### Android App Bundle
```bash
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Code Style
- Follow [Dart Style Guide](https://dart.dev/guides/language/effective-dart/style)
- Use meaningful variable and function names
- Add comments for complex logic
- Write tests for new features

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- SQLite for reliable local storage
- Material Design for UI inspiration
- Open source community for continuous support

## 📚 Learn More

- [Flutter Documentation](https://docs.flutter.dev/)
- [SQLite Documentation](https://www.sqlite.org/docs.html)
- [Dart Language Guide](https://dart.dev/guides)
- [Material Design Guidelines](https://material.io/design)

---

⭐ **Star this repository if you found it helpful!**

Made with ❤️ using Flutter