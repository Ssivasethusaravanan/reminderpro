import 'package:flow/core/theme/app_theme.dart' show AppColors;
import 'package:flow/core/utils/extensions.dart';

import 'package:flow/features/reminder/domain/entities/reminder.dart'
    show Reminder;
import 'package:flow/features/reminder/presentation/bloc/reminder_bloc.dart'
    show ReminderBloc;
import 'package:flow/features/reminder/presentation/bloc/reminder_event.dart'
    show DeleteReminderRequested, MarkReminderCompleted;
import 'package:flow/features/reminder/presentation/bloc/reminders_state.dart'
    show ReminderLoaded;
import 'package:flow/features/reminder/presentation/widgets/reminder_info_row.dart'
    show DetailInfoRow;
import 'package:flow/routes/route_names.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart' show pop, GoRouterHelper;

class ReminderDetailPage extends StatefulWidget {
  final String reminderId;

  const ReminderDetailPage({
    super.key,
    required this.reminderId,
  });

  @override
  State<ReminderDetailPage> createState() => _ReminderDetailPageState();
}

class _ReminderDetailPageState extends State<ReminderDetailPage> {
  Reminder? _reminder;

  @override
  void initState() {
    super.initState();
    _loadReminder();
  }

  void _loadReminder() {
    final state = context.read<ReminderBloc>().state;
    if (state is ReminderLoaded) {
      try {
        _reminder =
            state.reminders.firstWhere((r) => r.id == widget.reminderId);
        setState(() {});
      } catch (e) {
        // Reminder not found
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_reminder == null) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => context.go(RouteNames.home),
            icon: const Icon(Icons.arrow_back_rounded),
          ),
        ),
        body: const Center(
          child: Text('Reminder not found'),
        ),
      );
    }

    final color = _getColorForType(_reminder!.type);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            backgroundColor: AppColors.background,
            leading: IconButton(
              onPressed: () => context.go(RouteNames.home),
              icon: const Icon(Icons.arrow_back_rounded),
            ),
            actions: [
              IconButton(
                onPressed: () => _showEditDialog(),
                icon: const Icon(Icons.edit_rounded),
                tooltip: 'Edit',
              ),
              IconButton(
                onPressed: () => _showDeleteDialog(),
                icon: const Icon(Icons.delete_rounded),
                tooltip: 'Delete',
              ),
              const SizedBox(width: 8),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [color, color.withOpacity(0.7)],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                _getIconForType(_reminder!.type),
                                color: Colors.white,
                                size: 16,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                _reminder!.type,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms)
                            .slideY(begin: 0.2, end: 0),
                        const SizedBox(height: 12),
                        Text(
                          _reminder!.title,
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 100.ms)
                            .slideY(begin: 0.2, end: 0),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Status Card
                  if (_reminder!.isCompleted)
                    Container(
                      padding: const EdgeInsets.all(16),
                      margin: const EdgeInsets.only(bottom: 24),
                      decoration: BoxDecoration(
                        color: AppColors.success.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppColors.success.withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.check_circle_rounded,
                            color: AppColors.success,
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'This reminder has been completed',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: AppColors.success,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 400.ms)
                        .slideY(begin: 0.2, end: 0),

                  // Description Section
                  if (_reminder!.description.isNotEmpty) ...[
                    Text(
                      'Description',
                      style: Theme.of(context).textTheme.titleMedium,
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 200.ms)
                        .slideY(begin: 0.2, end: 0),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.surfaceLight),
                      ),
                      child: Text(
                        _reminder!.description,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 250.ms)
                        .slideY(begin: 0.2, end: 0),
                    const SizedBox(height: 24),
                  ],

                  // Details Section
                  Text(
                    'Details',
                    style: Theme.of(context).textTheme.titleMedium,
                  )
                      .animate()
                      .fadeIn(duration: 400.ms, delay: 300.ms)
                      .slideY(begin: 0.2, end: 0),
                  const SizedBox(height: 12),

                  DetailInfoRow(
                    icon: Icons.calendar_today_rounded,
                    label: 'Date & Time',
                    value: _reminder!.dateTime.toFormattedDateTime(),
                    color: color,
                  )
                      .animate()
                      .fadeIn(duration: 400.ms, delay: 350.ms)
                      .slideX(begin: -0.2, end: 0),

                  DetailInfoRow(
                    icon: Icons.flag_rounded,
                    label: 'Priority',
                    value: _reminder!.priority,
                    color: _getPriorityColor(_reminder!.priority),
                  )
                      .animate()
                      .fadeIn(duration: 400.ms, delay: 400.ms)
                      .slideX(begin: -0.2, end: 0),

                  if (_reminder!.repeatEnabled)
                    DetailInfoRow(
                      icon: Icons.repeat_rounded,
                      label: 'Repeat',
                      value: _reminder!.repeatInterval ?? 'Daily',
                      color: AppColors.info,
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 450.ms)
                        .slideX(begin: -0.2, end: 0),

                  if (_reminder!.amount != null)
                    DetailInfoRow(
                      icon: Icons.currency_rupee_rounded,
                      label: 'Amount',
                      value: _reminder!.amount!.toCurrency(),
                      color: AppColors.warning,
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 500.ms)
                        .slideX(begin: -0.2, end: 0),

                  if (_reminder!.personName != null)
                    DetailInfoRow(
                      icon: Icons.person_rounded,
                      label: 'Person',
                      value: _reminder!.personName!,
                      color: AppColors.primary,
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 550.ms)
                        .slideX(begin: -0.2, end: 0),

                  if (_reminder!.phoneNumber != null)
                    DetailInfoRow(
                      icon: Icons.phone_rounded,
                      label: 'Phone',
                      value: _reminder!.phoneNumber!,
                      color: AppColors.info,
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 600.ms)
                        .slideX(begin: -0.2, end: 0),

                  const SizedBox(height: 24),

                  // Metadata
                  Text(
                    'Information',
                    style: Theme.of(context).textTheme.titleMedium,
                  )
                      .animate()
                      .fadeIn(duration: 400.ms, delay: 650.ms)
                      .slideY(begin: 0.2, end: 0),
                  const SizedBox(height: 12),

                  DetailInfoRow(
                    icon: Icons.add_circle_outline_rounded,
                    label: 'Created',
                    value: _reminder!.createdAt.toFormattedDateTime(),
                    color: AppColors.textTertiary,
                  )
                      .animate()
                      .fadeIn(duration: 400.ms, delay: 700.ms)
                      .slideX(begin: -0.2, end: 0),

                  DetailInfoRow(
                    icon: Icons.update_rounded,
                    label: 'Last Updated',
                    value: _reminder!.updatedAt.toFormattedDateTime(),
                    color: AppColors.textTertiary,
                  )
                      .animate()
                      .fadeIn(duration: 400.ms, delay: 750.ms)
                      .slideX(begin: -0.2, end: 0),

                  const SizedBox(height: 32),

                  // Action Buttons
                  if (!_reminder!.isCompleted)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => _markAsComplete(),
                        icon: const Icon(Icons.check_circle_rounded),
                        label: const Text('Mark as Complete'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.success,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 800.ms)
                        .slideY(begin: 0.3, end: 0),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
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

  void _showEditDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Edit Reminder'),
        content: const Text('Edit functionality will be available soon.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Delete Reminder'),
        content: const Text('Are you sure you want to delete this reminder?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context
                  .read<ReminderBloc>()
                  .add(DeleteReminderRequested(widget.reminderId));

              context.showSnackBar('Reminder deleted', isError: false);
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _markAsComplete() {
    context.read<ReminderBloc>().add(MarkReminderCompleted(widget.reminderId));
    context.showSnackBar('Reminder marked as complete', isError: false);
    context.go(RouteNames.home);
  }
}
