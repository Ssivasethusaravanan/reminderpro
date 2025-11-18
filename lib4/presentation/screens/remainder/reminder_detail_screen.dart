// lib4/presentation/screens/reminder/reminder_detail_screen.dart (continued)
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:flow/core/constance/app_colors.dart';
import 'package:flow/core/constance/app_dimensions.dart';
import 'package:flow/domain/entities/reminder.dart';
import 'package:flow/presentation/bloc/reminder/reminder_event.dart';
import 'package:flow/presentation/bloc/reminder/reminder_event.dart';
import 'package:flow/presentation/bloc/reminder/reminder_state.dart';
import 'package:flow/presentation/widgets/custom_button.dart';

class ReminderDetailScreen extends StatelessWidget {
  const ReminderDetailScreen({Key? key}) : super(key: key);

  void _handleEdit(BuildContext context, Reminder reminder) {
    Navigator.pushNamed(
      context,
      '/edit-reminder',
      arguments: reminder,
    );
  }

  void _handleMarkAsCompleted(BuildContext context, String reminderId) {
    context.read<ReminderBloc>().add(
          MarkReminderAsCompleted(reminderId: reminderId),
        );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Reminder marked as completed'),
        backgroundColor: AppColors.success,
      ),
    );
    Navigator.pop(context);
  }

  void _handleDelete(BuildContext context, String reminderId) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Reminder'),
        content: const Text(
          'Are you sure you want to delete this reminder? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<ReminderBloc>().add(
                    DeleteReminder(reminderId: reminderId),
                  );
              Navigator.pop(dialogContext);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Reminder deleted'),
                  backgroundColor: AppColors.success,
                ),
              );
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReminderBloc, ReminderState>(
      builder: (context, state) {
        final reminder = state.selectedReminder;

        if (reminder == null) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Reminder Details'),
            ),
            body: const Center(
              child: Text('No reminder selected'),
            ),
          );
        }

        final isOverdue = reminder.dateTime.isBefore(DateTime.now()) &&
            reminder.status != ReminderStatus.completed;
        final isCompleted = reminder.status == ReminderStatus.completed;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Reminder Details'),
            elevation: 0,
            actions: [
              if (!isCompleted)
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => _handleEdit(context, reminder),
                ),
              IconButton(
                icon: const Icon(Icons.delete, color: AppColors.error),
                onPressed: () => _handleDelete(context, reminder.id),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(reminder, isOverdue, isCompleted),
                _buildDetailsSection(reminder),
                _buildMetadataSection(reminder),
                if (!isCompleted) _buildActionsSection(context, reminder),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(Reminder reminder, bool isOverdue, bool isCompleted) {
    Color backgroundColor;
    Color textColor;
    String statusText;

    if (isCompleted) {
      backgroundColor = AppColors.success;
      textColor = Colors.white;
      statusText = 'COMPLETED';
    } else if (isOverdue) {
      backgroundColor = AppColors.error;
      textColor = Colors.white;
      statusText = 'OVERDUE';
    } else {
      backgroundColor = AppColors.primary;
      textColor = Colors.white;
      statusText = 'PENDING';
    }

    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(AppDimensions.radiusL),
          bottomRight: Radius.circular(AppDimensions.radiusL),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingM,
              vertical: AppDimensions.paddingS,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(AppDimensions.radiusS),
            ),
            child: Text(
              statusText,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: textColor,
                letterSpacing: 1.2,
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.paddingM),
          Text(
            reminder.title,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(height: AppDimensions.paddingM),
          Row(
            children: [
              Icon(Icons.access_time, color: textColor, size: 20),
              const SizedBox(width: AppDimensions.paddingS),
              Text(
                DateFormat('EEEE, MMM d, y - h:mm a').format(reminder.dateTime),
                style: TextStyle(
                  fontSize: 16,
                  color: textColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsSection(Reminder reminder) {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (reminder.description.isNotEmpty) ...[
            const Text(
              'Description',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppDimensions.paddingS),
            Text(
              reminder.description,
              style: const TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
                height: 1.5,
              ),
            ),
            const SizedBox(height: AppDimensions.paddingL),
          ],
          Row(
            children: [
              Expanded(
                child: _buildInfoCard(
                  'Priority',
                  reminder.priority.toString().split('.').last.toUpperCase(),
                  _getPriorityColor(reminder.priority),
                  _getPriorityIcon(reminder.priority),
                ),
              ),
              const SizedBox(width: AppDimensions.paddingM),
              Expanded(
                child: _buildInfoCard(
                  'Category',
                  reminder.category.toString().split('.').last.toUpperCase(),
                  _getCategoryColor(reminder.category),
                  _getCategoryIcon(reminder.category),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.paddingM),
          if (reminder.notificationEnabled)
            _buildNotificationCard(reminder.notificationAdvanceMinutes),
          if (reminder.tags.isNotEmpty) ...[
            const SizedBox(height: AppDimensions.paddingM),
            _buildTagsCard(reminder.tags),
          ],
        ],
      ),
    );
  }

  Widget _buildMetadataSection(Reminder reminder) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingL),
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      ),
      child: Column(
        children: [
          _buildMetadataRow(
            'Created',
            DateFormat('MMM d, y h:mm a').format(reminder.createdAt),
          ),
          const Divider(height: 24),
          _buildMetadataRow(
            'Last Updated',
            DateFormat('MMM d, y h:mm a').format(reminder.updatedAt),
          ),
        ],
      ),
    );
  }

  Widget _buildActionsSection(BuildContext context, Reminder reminder) {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      child: CustomButton(
        text: 'Mark as Completed',
        onPressed: () => _handleMarkAsCompleted(context, reminder.id),
        icon: Icons.check_circle,
        isFullWidth: true,
      ),
    );
  }

  Widget _buildInfoCard(
      String label, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: AppDimensions.paddingS),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.paddingS),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationCard(int advanceMinutes) {
    String displayText;
    if (advanceMinutes < 60) {
      displayText = '$advanceMinutes minutes before';
    } else if (advanceMinutes == 60) {
      displayText = '1 hour before';
    } else if (advanceMinutes < 1440) {
      displayText = '${advanceMinutes ~/ 60} hours before';
    } else {
      displayText = '${advanceMinutes ~/ 1440} day(s) before';
    }

    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: AppColors.info.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        border: Border.all(color: AppColors.info.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.notifications_active, color: AppColors.info),
          const SizedBox(width: AppDimensions.paddingM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Notification',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.info,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  displayText,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.info,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTagsCard(List<String> tags) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tags',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: AppDimensions.paddingS),
          Wrap(
            spacing: AppDimensions.paddingS,
            runSpacing: AppDimensions.paddingS,
            children: tags.map((tag) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingM,
                  vertical: AppDimensions.paddingS,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                  border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                ),
                child: Text(
                  tag,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildMetadataRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Color _getPriorityColor(Priority priority) {
    switch (priority) {
      case Priority.high:
        return AppColors.error;
      case Priority.medium:
        return AppColors.warning;
      case Priority.low:
        return AppColors.success;
    }
  }

  IconData _getPriorityIcon(Priority priority) {
    switch (priority) {
      case Priority.high:
        return Icons.priority_high;
      case Priority.medium:
        return Icons.drag_handle;
      case Priority.low:
        return Icons.low_priority;
    }
  }

  Color _getCategoryColor(ReminderCategory category) {
    switch (category) {
      case ReminderCategory.work:
        return AppColors.primary;
      case ReminderCategory.personal:
        return AppColors.info;
      case ReminderCategory.health:
        return AppColors.error;
      case ReminderCategory.finance:
        return AppColors.success;
      case ReminderCategory.shopping:
        return AppColors.warning;
      case ReminderCategory.other:
        return AppColors.textSecondary;
    }
  }

  IconData _getCategoryIcon(ReminderCategory category) {
    switch (category) {
      case ReminderCategory.work:
        return Icons.work_outline;
      case ReminderCategory.personal:
        return Icons.person_outline;
      case ReminderCategory.health:
        return Icons.favorite_outline;
      case ReminderCategory.finance:
        return Icons.attach_money;
      case ReminderCategory.shopping:
        return Icons.shopping_cart_outlined;
      case ReminderCategory.other:
        return Icons.label_outline;
    }
  }
}
