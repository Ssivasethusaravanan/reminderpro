import 'package:flow/core/theme/app_theme.dart' show AppColors;
import 'package:flow/features/reminder/domain/entities/reminder.dart'
    show Reminder;
import 'package:flutter/material.dart';

class TypeDistributionChart extends StatelessWidget {
  final List<Reminder> reminders;

  const TypeDistributionChart({
    super.key,
    required this.reminders,
  });

  @override
  Widget build(BuildContext context) {
    final typeCount = <String, int>{};

    for (var reminder in reminders) {
      typeCount[reminder.type] = (typeCount[reminder.type] ?? 0) + 1;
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
        children: typeCount.entries.map((entry) {
          final percentage = (entry.value / total * 100).toStringAsFixed(1);
          final color = _getColorForType(entry.key);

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
                    value: entry.value / total,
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
}
