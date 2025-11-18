import 'package:flow/core/theme/app_theme.dart' show AppColors;
import 'package:flow/features/reminder/presentation/bloc/reminder_bloc.dart'
    show ReminderBloc;
import 'package:flow/features/reminder/presentation/bloc/reminders_state.dart'
    show ReminderError, ReminderLoaded, ReminderLoading, ReminderState;
import 'package:flow/features/statistics/presentation/widgets/completion_trend_chart.dart'
    show CompletionTrendChart;
import 'package:flow/features/statistics/presentation/widgets/priority_breakdown_chart.dart'
    show PriorityBreakdownChart;
import 'package:flow/features/statistics/presentation/widgets/status_summary_card.dart'
    show StatsSummaryCard;
import 'package:flow/features/statistics/presentation/widgets/type_distribution_chart.dart'
    show TypeDistributionChart;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StatisticsWebPage extends StatelessWidget {
  const StatisticsWebPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(32),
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
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.bar_chart_rounded,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Statistics & Analytics',
                        style:
                            Theme.of(context).textTheme.headlineLarge?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Comprehensive insights into your reminders',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Colors.white.withOpacity(0.9),
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: BlocBuilder<ReminderBloc, ReminderState>(
              builder: (context, state) {
                if (state is ReminderLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is ReminderError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline_rounded,
                          size: 80,
                          color: AppColors.error,
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'Failed to load statistics',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ],
                    ),
                  );
                }

                if (state is ReminderLoaded) {
                  final reminders = state.reminders;
                  final total = reminders.length;
                  final completed =
                      reminders.where((r) => r.isCompleted).length;
                  final active = total - completed;
                  final overdue = reminders
                      .where((r) =>
                          !r.isCompleted && r.dateTime.isBefore(DateTime.now()))
                      .length;

                  if (total == 0) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.assessment_outlined,
                            size: 100,
                            color: AppColors.textTertiary.withOpacity(0.5),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            'No statistics available',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Create some reminders to see your analytics',
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      color: AppColors.textTertiary,
                                    ),
                          ),
                        ],
                      ),
                    );
                  }

                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Summary Cards - 4 columns
                        Row(
                          children: [
                            Expanded(
                              child: StatsSummaryCard(
                                title: 'Total Reminders',
                                value: total.toString(),
                                icon: Icons.inventory_2_rounded,
                                color: AppColors.primary,
                              )
                                  .animate()
                                  .fadeIn(duration: 400.ms)
                                  .slideX(begin: -0.2, end: 0),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: StatsSummaryCard(
                                title: 'Active',
                                value: active.toString(),
                                icon: Icons.pending_actions_rounded,
                                color: AppColors.info,
                              )
                                  .animate()
                                  .fadeIn(duration: 400.ms, delay: 100.ms)
                                  .slideX(begin: -0.2, end: 0),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: StatsSummaryCard(
                                title: 'Completed',
                                value: completed.toString(),
                                icon: Icons.check_circle_rounded,
                                color: AppColors.success,
                              )
                                  .animate()
                                  .fadeIn(duration: 400.ms, delay: 200.ms)
                                  .slideX(begin: -0.2, end: 0),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: StatsSummaryCard(
                                title: 'Overdue',
                                value: overdue.toString(),
                                icon: Icons.warning_rounded,
                                color: AppColors.error,
                              )
                                  .animate()
                                  .fadeIn(duration: 400.ms, delay: 300.ms)
                                  .slideX(begin: -0.2, end: 0),
                            ),
                          ],
                        ),

                        const SizedBox(height: 40),

                        // Charts - 2 columns
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Type Distribution',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall,
                                  )
                                      .animate()
                                      .fadeIn(duration: 400.ms, delay: 400.ms)
                                      .slideY(begin: 0.2, end: 0),
                                  const SizedBox(height: 20),
                                  TypeDistributionChart(reminders: reminders)
                                      .animate()
                                      .fadeIn(duration: 400.ms, delay: 500.ms)
                                      .scale(begin: const Offset(0.95, 0.95)),
                                ],
                              ),
                            ),
                            const SizedBox(width: 32),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Priority Breakdown',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall,
                                  )
                                      .animate()
                                      .fadeIn(duration: 400.ms, delay: 600.ms)
                                      .slideY(begin: 0.2, end: 0),
                                  const SizedBox(height: 20),
                                  PriorityBreakdownChart(reminders: reminders)
                                      .animate()
                                      .fadeIn(duration: 400.ms, delay: 700.ms)
                                      .scale(begin: const Offset(0.95, 0.95)),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 40),

                        // Completion Rate - Full width
                        Text(
                          'Completion Rate',
                          style: Theme.of(context).textTheme.headlineSmall,
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 800.ms)
                            .slideY(begin: 0.2, end: 0),

                        const SizedBox(height: 20),

                        CompletionTrendChart(
                          completed: completed,
                          total: total,
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 900.ms)
                            .scale(begin: const Offset(0.95, 0.95)),

                        const SizedBox(height: 40),
                      ],
                    ),
                  );
                }

                return const Center(child: Text('No data'));
              },
            ),
          ),
        ],
      ),
    );
  }
}
