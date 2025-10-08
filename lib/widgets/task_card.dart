import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../services/task_service.dart';
import '../utils/app_theme.dart';
import '../utils/date_utils.dart' as date_utils;
import 'edit_task_dialog.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final bool showDate;
  final bool isOverdue;

  const TaskCard({
    super.key,
    required this.task,
    this.showDate = true,
    this.isOverdue = false,
  });

  @override
  Widget build(BuildContext context) {
    final taskService = Provider.of<TaskService>(context, listen: false);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: AppTheme.cardDecoration.copyWith(
        border: isOverdue 
            ? Border.all(color: AppTheme.errorColor.withValues(alpha: 0.3), width: 1)
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _showTaskDetails(context),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Completion checkbox
                GestureDetector(
                  onTap: () => taskService.toggleTaskCompletion(task.id),
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: task.isCompleted 
                            ? AppTheme.successColor 
                            : AppTheme.textTertiary,
                        width: 2,
                      ),
                      color: task.isCompleted 
                          ? AppTheme.successColor 
                          : Colors.transparent,
                    ),
                    child: task.isCompleted
                        ? const Icon(
                            Icons.check,
                            size: 16,
                            color: Colors.white,
                          )
                        : null,
                  ),
                ),
                const SizedBox(width: 12),

                // Task content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Text(
                        task.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: task.isCompleted 
                              ? AppTheme.textSecondary 
                              : AppTheme.textPrimary,
                          decoration: task.isCompleted 
                              ? TextDecoration.lineThrough 
                              : null,
                        ),
                      ),

                      // Description
                      if (task.description != null && task.description!.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          task.description!,
                          style: TextStyle(
                            fontSize: 14,
                            color: task.isCompleted 
                                ? AppTheme.textTertiary 
                                : AppTheme.textSecondary,
                            decoration: task.isCompleted 
                                ? TextDecoration.lineThrough 
                                : null,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],

                      const SizedBox(height: 8),

                      // Date and time info
                      Row(
                        children: [
                          if (showDate) ...[
                            Icon(
                              isOverdue ? Icons.warning : Icons.calendar_today,
                              size: 14,
                              color: isOverdue 
                                  ? AppTheme.errorColor 
                                  : AppTheme.textTertiary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              date_utils.DateUtils.getRelativeDateString(task.dueDate),
                              style: TextStyle(
                                fontSize: 12,
                                color: isOverdue 
                                    ? AppTheme.errorColor 
                                    : AppTheme.textTertiary,
                                fontWeight: isOverdue ? FontWeight.w500 : null,
                              ),
                            ),
                          ],

                          if (task.reminderTime != null) ...[
                            if (showDate) const SizedBox(width: 12),
                            Icon(
                              Icons.notifications,
                              size: 14,
                              color: AppTheme.textTertiary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              date_utils.DateUtils.formatTime(task.reminderTime!),
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppTheme.textTertiary,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),

                // Actions menu
                PopupMenuButton<String>(
                  icon: const Icon(
                    Icons.more_vert,
                    color: AppTheme.textTertiary,
                    size: 20,
                  ),
                  onSelected: (value) => _handleMenuAction(context, value),
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(Icons.edit, size: 18),
                          SizedBox(width: 8),
                          Text('Edit'),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'toggle',
                      child: Row(
                        children: [
                          Icon(
                            task.isCompleted ? Icons.undo : Icons.check,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(task.isCompleted ? 'Mark Incomplete' : 'Mark Complete'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete, size: 18, color: AppTheme.errorColor),
                          SizedBox(width: 8),
                          Text('Delete', style: TextStyle(color: AppTheme.errorColor)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showTaskDetails(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(task.title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (task.description != null && task.description!.isNotEmpty) ...[
              const Text(
                'Description:',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 4),
              Text(task.description!),
              const SizedBox(height: 16),
            ],
            const Text(
              'Due Date:',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 4),
            Text(date_utils.DateUtils.formatDateTime(task.dueDate)),
            if (task.reminderTime != null) ...[
              const SizedBox(height: 16),
              const Text(
                'Reminder:',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 4),
              Text(date_utils.DateUtils.formatDateTime(task.reminderTime!)),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                const Text(
                  'Status:',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: task.isCompleted 
                        ? AppTheme.successColor.withValues(alpha: 0.1)
                        : AppTheme.warningColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    task.isCompleted ? 'Completed' : 'Pending',
                    style: TextStyle(
                      color: task.isCompleted 
                          ? AppTheme.successColor 
                          : AppTheme.warningColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _showEditDialog(context);
            },
            child: const Text('Edit'),
          ),
        ],
      ),
    );
  }

  void _handleMenuAction(BuildContext context, String action) {
    final taskService = Provider.of<TaskService>(context, listen: false);
    
    switch (action) {
      case 'edit':
        _showEditDialog(context);
        break;
      case 'toggle':
        taskService.toggleTaskCompletion(task.id);
        break;
      case 'delete':
        _showDeleteDialog(context, taskService);
        break;
    }
  }

  void _showEditDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => EditTaskDialog(task: task),
    );
  }

  void _showDeleteDialog(BuildContext context, TaskService taskService) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Task'),
        content: Text('Are you sure you want to delete "${task.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              taskService.deleteTask(task.id);
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Task deleted'),
                  backgroundColor: AppTheme.successColor,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}