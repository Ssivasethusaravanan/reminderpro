import 'package:flow/core/theme/app_theme.dart' show AppColors;
import 'package:flutter/material.dart';

class ReminderTypeSelector extends StatelessWidget {
  final List<String> types;
  final String selectedType;
  final Function(String) onTypeSelected;

  const ReminderTypeSelector({
    super.key,
    required this.types,
    required this.selectedType,
    required this.onTypeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: types.map((type) {
        final isSelected = selectedType == type;
        final color = _getColorForType(type);

        return InkWell(
          onTap: () => onTypeSelected(type),
          borderRadius: BorderRadius.circular(12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? color.withOpacity(0.2) : AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? color : AppColors.surfaceLight,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _getIconForType(type),
                  color: isSelected ? color : AppColors.textSecondary,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  type,
                  style: TextStyle(
                    color: isSelected ? color : AppColors.textPrimary,
                    fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.normal,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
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
      case 'Custom':
        return AppColors.customReminder;
      default:
        return AppColors.primary;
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
      case 'Custom':
        return Icons.notifications_rounded;
      default:
        return Icons.notifications_rounded;
    }
  }
}
