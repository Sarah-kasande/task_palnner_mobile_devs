import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/task_service.dart';
import '../services/storage_service.dart';
import '../utils/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Consumer<TaskService>(
        builder: (context, taskService, child) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // App Info Section
              _buildSectionHeader('App Information'),
              _buildInfoCard(
                icon: Icons.info_outline,
                title: 'Study Planner',
                subtitle: 'Professional task management app',
                color: AppTheme.primaryColor,
              ),
              const SizedBox(height: 16),

              // Storage Section
              _buildSectionHeader('Storage'),
              _buildInfoCard(
                icon: Icons.storage,
                title: 'Storage Method',
                subtitle: 'SharedPreferences (JSON)',
                color: AppTheme.accentColor,
              ),
              _buildInfoCard(
                icon: Icons.task_alt,
                title: 'Total Tasks',
                subtitle: '${taskService.tasks.length} tasks stored',
                color: AppTheme.successColor,
              ),
              const SizedBox(height: 16),

              // Preferences Section
              _buildSectionHeader('Preferences'),
              _buildSwitchCard(
                icon: Icons.notifications_active,
                title: 'Enable Reminders',
                subtitle: 'Show reminder notifications for tasks',
                value: taskService.remindersEnabled,
                onChanged: (value) => taskService.toggleReminders(value),
                color: AppTheme.warningColor,
              ),
              const SizedBox(height: 16),

              // Statistics Section
              _buildSectionHeader('Statistics'),
              _buildStatsGrid(taskService),
              const SizedBox(height: 16),

              // Actions Section
              _buildSectionHeader('Actions'),
              _buildActionCard(
                icon: Icons.refresh,
                title: 'Refresh Data',
                subtitle: 'Reload tasks from storage',
                color: AppTheme.primaryColor,
                onTap: () => _refreshData(context, taskService),
              ),
              _buildActionCard(
                icon: Icons.delete_forever,
                title: 'Clear All Data',
                subtitle: 'Delete all tasks and settings',
                color: AppTheme.errorColor,
                onTap: () => _showClearDataDialog(context, taskService),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppTheme.textSecondary,
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: AppTheme.cardDecoration,
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
            color: AppTheme.textPrimary,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: AppTheme.textSecondary),
        ),
      ),
    );
  }

  Widget _buildSwitchCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: AppTheme.cardDecoration,
      child: SwitchListTile(
        secondary: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
            color: AppTheme.textPrimary,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: AppTheme.textSecondary),
        ),
        value: value,
        onChanged: onChanged,
        activeThumbColor: AppTheme.primaryColor,
      ),
    );
  }

  Widget _buildActionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: AppTheme.cardDecoration,
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
            color: AppTheme.textPrimary,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: AppTheme.textSecondary),
        ),
        trailing: const Icon(Icons.chevron_right, color: AppTheme.textTertiary),
        onTap: onTap,
      ),
    );
  }

  Widget _buildStatsGrid(TaskService taskService) {
    final completedTasks = taskService.tasks.where((task) => task.isCompleted).length;
    final pendingTasks = taskService.tasks.length - completedTasks;
    final overdueTasks = taskService.getOverdueTasks().length;

    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            'Completed',
            completedTasks.toString(),
            AppTheme.successColor,
            Icons.check_circle,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildStatCard(
            'Pending',
            pendingTasks.toString(),
            AppTheme.warningColor,
            Icons.pending,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildStatCard(
            'Overdue',
            overdueTasks.toString(),
            AppTheme.errorColor,
            Icons.warning,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration,
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  void _refreshData(BuildContext context, TaskService taskService) async {
    await taskService.loadTasks();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Data refreshed successfully'),
          backgroundColor: AppTheme.successColor,
        ),
      );
    }
  }

  void _showClearDataDialog(BuildContext context, TaskService taskService) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.warning, color: AppTheme.errorColor),
            SizedBox(width: 8),
            Text('Clear All Data'),
          ],
        ),
        content: const Text(
          'This will permanently delete all your tasks and settings. This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              await StorageService.clearAllData();
              await taskService.loadTasks();
              await taskService.loadReminderSettings();
              if (context.mounted) {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('All data cleared successfully'),
                    backgroundColor: AppTheme.successColor,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
            ),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }
}