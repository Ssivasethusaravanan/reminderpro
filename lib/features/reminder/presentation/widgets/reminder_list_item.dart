import 'package:flow/core/theme/app_theme.dart' show AppColors;
import 'package:flow/core/utils/extensions.dart';
import 'package:flow/features/reminder/domain/entities/reminder.dart'
    show Reminder;
import 'package:flutter/material.dart';

class ReminderListItem extends StatelessWidget {
  final Reminder reminder;
  final VoidCallback onTap;
  final Function(DismissDirection)? onDismissed;
  final VoidCallback? onComplete;

  const ReminderListItem({
    super.key,
    required this.reminder,
    required this.onTap,
    this.onDismissed,
    this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    final color = _getColorForType(reminder.type);

    Widget child = Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: color.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                // Complete Checkbox
                if (!reminder.isCompleted && onComplete != null)
                  GestureDetector(
                    onTap: onComplete,
                    child: Container(
                      width: 24,
                      height: 24,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: color,
                          width: 2,
                        ),
                      ),
                    ),
                  ),

                // Icon
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    _getIconForType(reminder.type),
                    color: color,
                    size: 26,
                  ),
                ),

                const SizedBox(width: 16),

                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              reminder.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    decoration: reminder.isCompleted
                                        ? TextDecoration.lineThrough
                                        : null,
                                    color: reminder.isCompleted
                                        ? AppColors.textSecondary
                                        : AppColors.textPrimary,
                                  ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: color.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              reminder.type,
                              style: TextStyle(
                                color: color,
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (reminder.description.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          reminder.description,
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.schedule_rounded,
                            size: 14,
                            color: AppColors.textTertiary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            reminder.dateTime.toFormattedDateTime(),
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppColors.textTertiary,
                                      fontSize: 12,
                                    ),
                          ),
                          const SizedBox(width: 12),
                          // Priority Badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: _getPriorityColor(reminder.priority)
                                  .withOpacity(0.15),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              reminder.priority,
                              style: TextStyle(
                                color: _getPriorityColor(reminder.priority),
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Arrow
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: AppColors.textTertiary,
                ),
              ],
            ),
          ),
        ),
      ),
    );

    // Add Dismissible for swipe to delete
    if (onDismissed != null) {
      return Dismissible(
        key: Key(reminder.id),
        direction: DismissDirection.endToStart,
        onDismissed: onDismissed,
        background: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.only(right: 20),
          decoration: BoxDecoration(
            color: AppColors.error,
            borderRadius: BorderRadius.circular(20),
          ),
          alignment: Alignment.centerRight,
          child: const Icon(
            Icons.delete_rounded,
            color: Colors.white,
            size: 28,
          ),
        ),
        child: child,
      );
    }

    return child;
  }

  Color _getColorForType(String type) {
    switch (type) {
      case 'Payment':
        return AppColors.paymentReminder;
      case 'Recharge':
        return AppColors.rechargeReminder;
      case 'Meeting':
        return AppColors.meetingReminder;
      case 'Money Owed':
        return AppColors.moneyOwedReminder;
      case 'Money Lent':
        return AppColors.moneyLentReminder;
      default:
        return AppColors.customReminder;
    }
  }

  IconData _getIconForType(String type) {
    switch (type) {
      case 'Payment':
        return Icons.payment_rounded;
      case 'Recharge':
        return Icons.phone_android_rounded;
      case 'Meeting':
        return Icons.event_rounded;
      case 'Money Owed':
        return Icons.attach_money_rounded;
      case 'Money Lent':
        return Icons.account_balance_wallet_rounded;
      default:
        return Icons.notifications_rounded;
    }
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'Low':
        return AppColors.info;
      case 'Medium':
        return AppColors.warning;
      case 'High':
        return AppColors.error;
      case 'Urgent':
        return const Color(0xFFDC2626);
      default:
        return AppColors.primary;
    }
  }
}
