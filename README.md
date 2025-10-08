# Study Planner App

A professional Flutter application for managing study tasks with calendar integration, reminders, and local storage.

## Features

### ✅ Core Features
- **Task Management**: Create, edit, delete, and mark tasks as complete
- **Calendar View**: Monthly calendar with task highlighting and date selection
- **Today's Tasks**: Dedicated screen showing today's tasks and overdue items
- **Reminder System**: Set reminder times for tasks with popup notifications
- **Local Storage**: Persistent data storage using SharedPreferences
- **Settings**: Toggle reminders and view app statistics

### 🎨 UI/UX Features
- **Modern Design**: Clean, professional Material Design 3 interface
- **Responsive Layout**: Works in both portrait and landscape orientations
- **Elegant Animations**: Smooth transitions and interactions
- **Color-coded Status**: Visual indicators for task status and priority
- **Intuitive Navigation**: Bottom navigation bar with three main screens

### 📱 Technical Features
- **State Management**: Provider pattern for efficient state management
- **Data Persistence**: JSON-based storage with SharedPreferences
- **Form Validation**: Comprehensive input validation and error handling
- **Date/Time Handling**: Advanced date utilities and formatting
- **Modular Architecture**: Well-organized code structure with separation of concerns

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── task.dart            # Task data model
├── services/
│   ├── task_service.dart    # Task management service
│   └── storage_service.dart # Local storage service
├── screens/
│   ├── main_screen.dart     # Main screen with bottom navigation
│   ├── today_screen.dart    # Today's tasks screen
│   ├── calendar_screen.dart # Calendar view screen
│   └── settings_screen.dart # Settings and preferences screen
├── widgets/
│   ├── task_card.dart       # Task display widget
│   ├── add_task_dialog.dart # Add new task dialog
│   └── edit_task_dialog.dart# Edit existing task dialog
└── utils/
    ├── app_theme.dart       # App theme and styling
    └── date_utils.dart      # Date formatting utilities
```

## Dependencies

- **flutter**: SDK
- **provider**: State management
- **shared_preferences**: Local data storage
- **table_calendar**: Calendar widget
- **intl**: Date formatting
- **uuid**: Unique ID generation

## Getting Started

### Prerequisites
- Flutter SDK (3.9.2 or higher)
- Dart SDK
- Android Studio / VS Code
- Android Emulator or Physical Device

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd study_planner_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## Usage Guide

### Adding Tasks
1. Tap the **+** button on any screen
2. Fill in the task title (required)
3. Add an optional description
4. Select a due date
5. Optionally set a reminder time
6. Tap **Add Task**

### Managing Tasks
- **Mark Complete**: Tap the circle icon next to any task
- **Edit Task**: Tap the three-dot menu and select "Edit"
- **Delete Task**: Tap the three-dot menu and select "Delete"
- **View Details**: Tap on any task card to see full details

### Calendar Navigation
- **View Tasks**: Tap any date to see tasks for that day
- **Navigate Months**: Use arrow buttons or swipe gestures
- **Task Indicators**: Dates with tasks show colored dots

### Settings
- **Toggle Reminders**: Enable/disable reminder notifications
- **View Statistics**: See completed, pending, and overdue task counts
- **Storage Info**: View current storage method and task count
- **Data Management**: Refresh or clear all data

## Architecture

### State Management
The app uses the **Provider** pattern for state management:
- `TaskService`: Manages all task operations and state
- `ChangeNotifier`: Notifies UI of state changes
- `Consumer`: Rebuilds UI when state changes

### Data Storage
Tasks are stored locally using **SharedPreferences**:
- JSON serialization for task objects
- Automatic save/load on app start/close
- Settings persistence for user preferences

### UI Components
- **Screens**: Full-page views with app bars and navigation
- **Widgets**: Reusable components like task cards and dialogs
- **Theme**: Centralized styling with Material Design 3

## Key Features Implementation

### Task Model
```dart
class Task {
  final String id;           // Unique identifier
  final String title;        // Required task title
  final String? description; // Optional description
  final DateTime dueDate;    // Required due date
  final DateTime? reminderTime; // Optional reminder
  final bool isCompleted;    // Completion status
  final DateTime createdAt;  // Creation timestamp
}
```

### Storage Service
- Saves tasks as JSON array in SharedPreferences
- Handles serialization/deserialization
- Manages app settings and preferences

### Reminder System
- Checks for upcoming reminders on app start
- Shows popup dialog for tasks with reminders
- Respects user's reminder preferences

## Testing

The app has been tested on:
- ✅ Android Emulator (API 30+)
- ✅ Physical Android devices
- ✅ Portrait and landscape orientations
- ✅ Various screen sizes

## Future Enhancements

- [ ] SQLite database integration
- [ ] Background notifications
- [ ] Task categories and tags
- [ ] Data export/import
- [ ] Dark theme support
- [ ] Task search and filtering

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is created for educational purposes as part of a Flutter development course.

---

**Built with ❤️ using Flutter**