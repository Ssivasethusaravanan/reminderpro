import 'package:flow/core/theme/app_theme.dart' show AppColors;
import 'package:flow/features/reminder/presentation/bloc/reminder_bloc.dart'
    show ReminderBloc;
import 'package:flow/features/reminder/presentation/bloc/reminders_state.dart'
    show ReminderLoaded, ReminderLoading, ReminderError;
import 'package:flow/features/home/presentation/widgets/quick_action_button.dart'
    show QuickActionButton;
import 'package:flow/features/home/presentation/widgets/reminder_card.dart'
    show ReminderCard;
import 'package:flow/features/home/presentation/widgets/status_card.dart';
import 'package:flow/routes/route_names.dart' show RouteNames;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class HomeWebPage extends StatelessWidget {
  const HomeWebPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // App Bar
        SliverAppBar(
          expandedHeight: 180,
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
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.person_rounded,
                              color: Colors.white,
                              size: 32,
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Welcome back! 👋',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        color: Colors.white.withOpacity(0.9),
                                      ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'John Doe',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineLarge
                                      ?.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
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
                              size: 28,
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
            padding: const EdgeInsets.all(32),
            child: BlocBuilder<ReminderBloc, dynamic>(
              builder: (context, state) {
                if (state is ReminderLoading) {
                  return const SizedBox(
                    height: 600,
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
                        size: 80,
                        color: AppColors.error,
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Failed to load reminders',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 12),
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
                  final now = DateTime.now();
                  final pendingCount = reminders
                      .where((r) =>
                          !r.isCompleted &&
                          r.dateTime
                              .isAfter(now.add(const Duration(hours: 24))))
                      .length;
                  final overdueCount = reminders
                      .where((r) => !r.isCompleted && r.dateTime.isBefore(now))
                      .length;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Stats Cards - 4 in a row for web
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
                          const SizedBox(width: 16),
                          Expanded(
                            child: StatsCard(
                              title: 'Completed',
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
                          const SizedBox(width: 16),
                          Expanded(
                            child: StatsCard(
                              title: 'Pending',
                              value: pendingCount.toString(),
                              icon: Icons.schedule_rounded,
                              color: AppColors.warning,
                              gradient: AppColors.warningGradient,
                            )
                                .animate()
                                .fadeIn(duration: 400.ms, delay: 200.ms)
                                .slideX(begin: -0.2, end: 0),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: StatsCard(
                              title: 'Overdue',
                              value: overdueCount.toString(),
                              icon: Icons.error_rounded,
                              color: AppColors.error,
                              gradient: const [
                                AppColors.error,
                                Color(0xFFDC2626)
                              ],
                            )
                                .animate()
                                .fadeIn(duration: 400.ms, delay: 300.ms)
                                .slideX(begin: -0.2, end: 0),
                          ),
                        ],
                      ),

                      const SizedBox(height: 40),

                      // Quick Actions
                      Text(
                        'Quick Actions',
                        style: Theme.of(context).textTheme.headlineSmall,
                      )
                          .animate()
                          .fadeIn(duration: 400.ms)
                          .slideY(begin: 0.2, end: 0),

                      const SizedBox(height: 20),

                      Wrap(
                        spacing: 16,
                        runSpacing: 16,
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
                                RouteNames.createReminderWithType('Recharge')),
                          ),
                          QuickActionButton(
                            icon: Icons.event_rounded,
                            label: 'Meeting',
                            color: AppColors.meetingReminder,
                            onTap: () => context.go(
                                RouteNames.createReminderWithType('Meeting')),
                          ),
                          QuickActionButton(
                            icon: Icons.attach_money_rounded,
                            label: 'Money Owed',
                            color: AppColors.moneyOwedReminder,
                            onTap: () => context.go(
                                RouteNames.createReminderWithType(
                                    'Money Owed')),
                          ),
                          QuickActionButton(
                            icon: Icons.account_balance_wallet_rounded,
                            label: 'Money Lent',
                            color: AppColors.moneyLentReminder,
                            onTap: () => context.go(
                                RouteNames.createReminderWithType(
                                    'Money Lent')),
                          ),
                        ],
                      )
                          .animate()
                          .fadeIn(duration: 400.ms, delay: 200.ms)
                          .slideY(begin: 0.2, end: 0),

                      const SizedBox(height: 40),

                      // Upcoming Reminders
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Upcoming Reminders',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          TextButton(
                            onPressed: () =>
                                context.go(RouteNames.remindersList),
                            child: const Text('View All →'),
                          ),
                        ],
                      )
                          .animate()
                          .fadeIn(duration: 400.ms)
                          .slideY(begin: 0.2, end: 0),

                      const SizedBox(height: 20),

                      // 2 Column Grid for Web
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisExtent: 120,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                        itemCount: reminders.take(4).length,
                        itemBuilder: (context, index) {
                          final reminder = reminders[index];
                          return ReminderCard(
                            title: reminder.title,
                            description: reminder.description,
                            time: _formatDateTime(reminder.dateTime),
                            type: reminder.type,
                            color: _getColorForType(reminder.type),
                            onTap: () {
                              context.go(
                                  RouteNames.reminderDetailPath(reminder.id));
                            },
                          )
                              .animate()
                              .fadeIn(
                                  duration: 400.ms,
                                  delay: (300 + index * 100).ms)
                              .scale(
                                  begin: const Offset(0.9, 0.9),
                                  end: const Offset(1, 1));
                        },
                      ),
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
