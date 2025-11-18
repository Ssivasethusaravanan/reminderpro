import 'package:flow/core/theme/app_theme.dart' show AppColors;
import 'package:flow/features/reminder/domain/entities/reminder.dart'
    show Reminder;
import 'package:flutter/material.dart';

class PriorityBreakdownChart extends StatelessWidget {
  final List<Reminder> reminders;

  const PriorityBreakdownChart({
    super.key,
    required this.reminders,
  });

  @override
  Widget build(BuildContext context) {
    final priorityCount = <String, int>{
      'Low': 0,
      'Medium': 0,
      'High': 0,
      'Urgent': 0,
    };

    for (var reminder in reminders) {
      if (priorityCount.containsKey(reminder.priority)) {
        priorityCount[reminder.priority] =
            (priorityCount[reminder.priority] ?? 0) + 1;
      }
    }

    final total = reminders.length;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.surfaceLight),
      ),
      child: Column(
        children: priorityCount.entries.map((entry) {
          final percentage = total > 0
              ? (entry.value / total * 100).toStringAsFixed(1)
              : '0.0';
          final color = _getColorForPriority(entry.key);

          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          entry.key,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    Text(
                      '${entry.value} ($percentage%)',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: total > 0 ? entry.value / total : 0,
                    minHeight: 8,
                    backgroundColor: AppColors.surfaceLight,
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Color _getColorForPriority(String priority) {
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
