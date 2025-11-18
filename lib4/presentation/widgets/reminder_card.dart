// lib4/presentation/widgets/reminder_card.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flow/core/constance/app_colors.dart' show AppColors;
import 'package:flow/core/constance/app_dimensions.dart' show AppDimensions;

import '../../domain/entities/reminder.dart';

class ReminderCard extends StatelessWidget {
  final Reminder reminder;
  final VoidCallback? onTap;
  final VoidCallback? onComplete;
  final VoidCallback? onDelete;

  const ReminderCard({
    Key? key,
    required this.reminder,
    this.onTap,
    this.onComplete,
    this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isOverdue = reminder.dateTime.isBefore(DateTime.now()) &&
        reminder.status != ReminderStatus.completed;
    final isPending = reminder.status == ReminderStatus.pending;

    return Card(
      elevation: 2,
      margin: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingM,
        vertical: AppDimensions.paddingS,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        side: BorderSide(
          color: _getBorderColor(isOverdue, isPending),
          width: 2,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildPriorityIndicator(),
                  const SizedBox(width: AppDimensions.paddingS),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          reminder.title,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                            decoration:
                                reminder.status == ReminderStatus.completed
                                    ? TextDecoration.lineThrough
                                    : null,
                          ),
                        ),
                        const SizedBox(height: 4),
                        _buildCategoryChip(),
                      ],
                    ),
                  ),
                  if (reminder.status != ReminderStatus.completed)
                    PopupMenuButton(
                      icon: const Icon(Icons.more_vert),
                      itemBuilder: (context) => [
                        if (onComplete != null)
                          PopupMenuItem(
                            onTap: onComplete,
                            child: const Row(
                              children: [
                                Icon(Icons.check_circle_outline,
                                    color: AppColors.success),
                                SizedBox(width: AppDimensions.paddingS),
                                Text('Mark as Complete'),
                              ],
                            ),
                          ),
                        if (onDelete != null)
                          PopupMenuItem(
                            onTap: onDelete,
                            child: const Row(
                              children: [
                                Icon(Icons.delete_outline,
                                    color: AppColors.error),
                                SizedBox(width: AppDimensions.paddingS),
                                Text('Delete'),
                              ],
                            ),
                          ),
                      ],
                    ),
                ],
              ),
              if (reminder.description.isNotEmpty) ...[
                const SizedBox(height: AppDimensions.paddingS),
                Text(
                  reminder.description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              const SizedBox(height: AppDimensions.paddingM),
              Row(
                children: [
                  Icon(
                    Icons.access_time,
                    size: 16,
                    color:
                        isOverdue ? AppColors.error : AppColors.textSecondary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _formatDateTime(reminder.dateTime),
                    style: TextStyle(
                      fontSize: 14,
                      color:
                          isOverdue ? AppColors.error : AppColors.textSecondary,
                      fontWeight:
                          isOverdue ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                  const Spacer(),
                  if (reminder.tags.isNotEmpty) _buildTagsPreview(),
                ],
              ),
              if (isOverdue) ...[
                const SizedBox(height: AppDimensions.paddingS),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingS,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.error.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.warning_amber,
                          size: 16, color: AppColors.error),
                      SizedBox(width: 4),
                      Text(
                        'Overdue',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.error,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Color _getBorderColor(bool isOverdue, bool isPending) {
    if (reminder.status == ReminderStatus.completed) {
      return AppColors.success.withOpacity(0.5);
    }
    if (isOverdue) {
      return AppColors.error;
    }
    if (isPending) {
      return AppColors.warning;
    }
    return Colors.transparent;
  }

  Widget _buildPriorityIndicator() {
    Color color;
    switch (reminder.priority) {
      case Priority.high:
        color = AppColors.error;
        break;
      case Priority.medium:
        color = AppColors.warning;
        break;
      case Priority.low:
        color = AppColors.success;
        break;
    }

    return Container(
      width: 4,
      height: 50,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  Widget _buildCategoryChip() {
    IconData icon;
    Color color;

    switch (reminder.category) {
      case ReminderCategory.work:
        icon = Icons.work_outline;
        color = AppColors.primary;
        break;
      case ReminderCategory.personal:
        icon = Icons.person_outline;
        color = AppColors.info;
        break;
      case ReminderCategory.health:
        icon = Icons.favorite_outline;
        color = AppColors.error;
        break;
      case ReminderCategory.finance:
        icon = Icons.attach_money;
        color = AppColors.success;
        break;
      case ReminderCategory.shopping:
        icon = Icons.shopping_cart_outlined;
        color = AppColors.warning;
        break;
      case ReminderCategory.other:
        icon = Icons.label_outline;
        color = AppColors.textSecondary;
        break;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 4),
        Text(
          reminder.category.toString().split('.').last.toUpperCase(),
          style: TextStyle(
            fontSize: 12,
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildTagsPreview() {
    final displayTags = reminder.tags.take(2).toList();
    final remainingCount = reminder.tags.length - displayTags.length;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...displayTags.map(
          (tag) => Container(
            margin: const EdgeInsets.only(left: 4),
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radiusS),
            ),
            child: Text(
              tag,
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        if (remainingCount > 0)
          Container(
            margin: const EdgeInsets.only(left: 4),
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: AppColors.textDisabled.withOpacity(0.3),
              borderRadius: BorderRadius.circular(AppDimensions.radiusS),
            ),
            child: Text(
              '+$remainingCount',
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    );
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    final dateToCheck = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (dateToCheck == today) {
      return 'Today ${DateFormat('h:mm a').format(dateTime)}';
    } else if (dateToCheck == tomorrow) {
      return 'Tomorrow ${DateFormat('h:mm a').format(dateTime)}';
    } else {
      return DateFormat('MMM d, y h:mm a').format(dateTime);
    }
  }
}
