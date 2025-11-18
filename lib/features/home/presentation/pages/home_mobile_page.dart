import 'package:flow/core/theme/app_theme.dart' show AppColors;
import 'package:flow/features/reminder/presentation/bloc/reminder_bloc.dart'
    show ReminderBloc;
import 'package:flow/features/reminder/presentation/bloc/reminders_state.dart'
    show ReminderLoaded, ReminderLoading, ReminderError;
import 'package:flow/features/home/presentation/widgets/quick_action_button.dart'
    show QuickActionButton;
import 'package:flow/features/home/presentation/widgets/reminder_card.dart'
    show ReminderCard;
import 'package:flow/features/home/presentation/widgets/status_card.dart'
    show StatsCard;
import 'package:flow/routes/route_names.dart' show RouteNames;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class HomeMobilePage extends StatelessWidget {
  const HomeMobilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // App Bar
        SliverAppBar(
          expandedHeight: 140,
          floating: false,
          pinned: true,
          backgroundColor: AppColors.background,
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: AppColors.primaryGradient,
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.person_rounded,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Welcome back! 👋',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: Colors.white.withOpacity(0.9),
                                      ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'John Doe',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall
                                      ?.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(
                              Icons.notifications_outlined,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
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
            padding: const EdgeInsets.all(16),
            child: BlocBuilder<ReminderBloc, dynamic>(
              builder: (context, state) {
                if (state is ReminderLoading) {
                  return const SizedBox(
                    height: 400,
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                if (state is ReminderError) {
                  return Column(
                    children: [
                      Icon(
                        Icons.error_outline_rounded,
                        size: 64,
                        color: AppColors.error,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Failed to load reminders',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(state.message),
                    ],
                  );
                }

                if (state is ReminderLoaded) {
                  final reminders = state.reminders;
                  final activeCount =
                      reminders.where((r) => !r.isCompleted).length;
                  final completedCount =
                      reminders.where((r) => r.isCompleted).length;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Stats Cards
                      Row(
                        children: [
                          Expanded(
                            child: StatsCard(
                              title: 'Active',
                              value: activeCount.toString(),
                              icon: Icons.notifications_active_rounded,
                              color: AppColors.info,
                              gradient: const [
                                AppColors.info,
                                AppColors.primary
                              ],
                            )
                                .animate()
                                .fadeIn(duration: 400.ms)
                                .slideX(begin: -0.2, end: 0),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: StatsCard(
                              title: 'Done',
                              value: completedCount.toString(),
                              icon: Icons.check_circle_rounded,
                              color: AppColors.success,
                              gradient: const [
                                AppColors.success,
                                Color(0xFF059669)
                              ],
                            )
                                .animate()
                                .fadeIn(duration: 400.ms, delay: 100.ms)
                                .slideX(begin: -0.2, end: 0),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Quick Actions
                      Text(
                        'Quick Actions',
                        style: Theme.of(context).textTheme.titleLarge,
                      )
                          .animate()
                          .fadeIn(duration: 400.ms)
                          .slideY(begin: 0.2, end: 0),

                      const SizedBox(height: 12),

                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            QuickActionButton(
                              icon: Icons.payment_rounded,
                              label: 'Payment',
                              color: AppColors.paymentReminder,
                              onTap: () => context.go(
                                  RouteNames.createReminderWithType('Payment')),
                            ),
                            QuickActionButton(
                              icon: Icons.phone_android_rounded,
                              label: 'Recharge',
                              color: AppColors.rechargeReminder,
                              onTap: () => context.go(
                                  RouteNames.createReminderWithType(
                                      'Recharge')),
                            ),
                            QuickActionButton(
                              icon: Icons.event_rounded,
                              label: 'Meeting',
                              color: AppColors.meetingReminder,
                              onTap: () => context.go(
                                  RouteNames.createReminderWithType('Meeting')),
                            ),
                          ],
                        ),
                      )
                          .animate()
                          .fadeIn(duration: 400.ms, delay: 200.ms)
                          .slideY(begin: 0.2, end: 0),

                      const SizedBox(height: 24),

                      // Upcoming Reminders
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Upcoming',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          TextButton(
                            onPressed: () =>
                                context.go(RouteNames.remindersList),
                            child: const Text('See All'),
                          ),
                        ],
                      )
                          .animate()
                          .fadeIn(duration: 400.ms)
                          .slideY(begin: 0.2, end: 0),

                      const SizedBox(height: 12),

                      // Display upcoming reminders
                      ...reminders.take(3).map((reminder) {
                        return ReminderCard(
                          title: reminder.title,
                          description: reminder.description,
                          time: _formatDateTime(reminder.dateTime),
                          type: reminder.type,
                          color: _getColorForType(reminder.type),
                          onTap: () {
                            context
                                .go(RouteNames.reminderDetailPath(reminder.id));
                          },
                        )
                            .animate()
                            .fadeIn(duration: 400.ms)
                            .slideX(begin: 0.2, end: 0);
                      }).toList(),
                    ],
                  );
                }

                return const SizedBox();
              },
            ),
          ),
        ),
      ],
    );
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final reminderDate = DateTime(dateTime.year, dateTime.month, dateTime.day);

    String formattedDate;
    if (reminderDate == today) {
      formattedDate = 'Today';
    } else if (reminderDate == tomorrow) {
      formattedDate = 'Tomorrow';
    } else {
      formattedDate =
          '${reminderDate.month}/${reminderDate.day}/${reminderDate.year}';
    }

    return '$formattedDate, ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  Color _getColorForType(String type) {
    switch (type) {
      case 'Payment':
        return AppColors.paymentReminder;
      case 'Meeting':
        return AppColors.meetingReminder;
      case 'Recharge':
        return AppColors.rechargeReminder;
      case 'Money Owed':
        return AppColors.moneyOwedReminder;
      case 'Money Lent':
        return AppColors.moneyLentReminder;
      default:
        return AppColors.customReminder;
    }
  }
}
