import 'package:flutter/material.dart';
import '../models/task.dart';
import 'storage_service.dart';

class TaskService extends ChangeNotifier {
  List<Task> _tasks = [];
  bool _remindersEnabled = true;

  List<Task> get tasks => _tasks;
  bool get remindersEnabled => _remindersEnabled;

  // Initialize the service
  Future<void> initialize() async {
    await loadTasks();
    await loadReminderSettings();
  }

  // Load tasks from storage
  Future<void> loadTasks() async {
    _tasks = await StorageService.loadTasks();
    notifyListeners();
  }

  // Load reminder settings
  Future<void> loadReminderSettings() async {
    _remindersEnabled = await StorageService.loadReminderSettings();
    notifyListeners();
  }

  // Add a new task
  Future<void> addTask(Task task) async {
    _tasks.add(task);
    await StorageService.saveTasks(_tasks);
    notifyListeners();
  }

  // Update an existing task
  Future<void> updateTask(Task updatedTask) async {
    final index = _tasks.indexWhere((task) => task.id == updatedTask.id);
    if (index != -1) {
      _tasks[index] = updatedTask;
      await StorageService.saveTasks(_tasks);
      notifyListeners();
    }
  }

  // Delete a task
  Future<void> deleteTask(String taskId) async {
    _tasks.removeWhere((task) => task.id == taskId);
    await StorageService.saveTasks(_tasks);
    notifyListeners();
  }

  // Toggle task completion
  Future<void> toggleTaskCompletion(String taskId) async {
    final index = _tasks.indexWhere((task) => task.id == taskId);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(isCompleted: !_tasks[index].isCompleted);
      await StorageService.saveTasks(_tasks);
      notifyListeners();
    }
  }

  // Get tasks for a specific date
  List<Task> getTasksForDate(DateTime date) {
    return _tasks.where((task) {
      return task.dueDate.year == date.year &&
             task.dueDate.month == date.month &&
             task.dueDate.day == date.day;
    }).toList();
  }

  // Get today's tasks
  List<Task> getTodaysTasks() {
    final today = DateTime.now();
    return getTasksForDate(today);
  }

  // Get overdue tasks
  List<Task> getOverdueTasks() {
    final now = DateTime.now();
    return _tasks.where((task) {
      return !task.isCompleted && task.dueDate.isBefore(now);
    }).toList();
  }

  // Toggle reminder settings
  Future<void> toggleReminders(bool enabled) async {
    _remindersEnabled = enabled;
    await StorageService.saveReminderSettings(enabled);
    notifyListeners();
  }

  // Check for tasks with reminders
  List<Task> getTasksWithReminders() {
    if (!_remindersEnabled) return [];
    
    final now = DateTime.now();
    return _tasks.where((task) {
      return task.reminderTime != null && 
             !task.isCompleted &&
             task.reminderTime!.isBefore(now.add(const Duration(minutes: 5))) &&
             task.reminderTime!.isAfter(now.subtract(const Duration(minutes: 5)));
    }).toList();
  }
}