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

class StatisticsMobilePage extends StatelessWidget {
  const StatisticsMobilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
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
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.bar_chart_rounded,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Statistics',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Your reminder insights',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: Colors.white.withOpacity(0.9),
                                        ),
                                  ),
                                ],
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
          BlocBuilder<ReminderBloc, ReminderState>(
            builder: (context, state) {
              if (state is ReminderLoading) {
                return const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              if (state is ReminderError) {
                return SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline_rounded,
                          size: 64,
                          color: AppColors.error,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Failed to load statistics',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ],
                    ),
                  ),
                );
              }

              if (state is ReminderLoaded) {
                final reminders = state.reminders;
                final total = reminders.length;
                final completed = reminders.where((r) => r.isCompleted).length;
                final active = total - completed;
                final overdue = reminders
                    .where((r) =>
                        !r.isCompleted && r.dateTime.isBefore(DateTime.now()))
                    .length;

                if (total == 0) {
                  return SliverFillRemaining(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.assessment_outlined,
                            size: 80,
                            color: AppColors.textTertiary.withOpacity(0.5),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No statistics yet',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Create reminders to see your insights',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: AppColors.textTertiary,
                                ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Summary Cards
                        Row(
                          children: [
                            Expanded(
                              child: StatsSummaryCard(
                                title: 'Total',
                                value: total.toString(),
                                icon: Icons.inventory_2_rounded,
                                color: AppColors.primary,
                              )
                                  .animate()
                                  .fadeIn(duration: 400.ms)
                                  .slideX(begin: -0.2, end: 0),
                            ),
                            const SizedBox(width: 12),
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
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: StatsSummaryCard(
                                title: 'Done',
                                value: completed.toString(),
                                icon: Icons.check_circle_rounded,
                                color: AppColors.success,
                              )
                                  .animate()
                                  .fadeIn(duration: 400.ms, delay: 200.ms)
                                  .slideX(begin: -0.2, end: 0),
                            ),
                            const SizedBox(width: 12),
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

                        const SizedBox(height: 32),

                        // Charts Section
                        Text(
                          'Type Distribution',
                          style: Theme.of(context).textTheme.titleLarge,
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 400.ms)
                            .slideY(begin: 0.2, end: 0),

                        const SizedBox(height: 16),

                        TypeDistributionChart(reminders: reminders)
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 500.ms)
                            .scale(begin: const Offset(0.95, 0.95)),

                        const SizedBox(height: 32),

                        Text(
                          'Priority Breakdown',
                          style: Theme.of(context).textTheme.titleLarge,
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 600.ms)
                            .slideY(begin: 0.2, end: 0),

                        const SizedBox(height: 16),

                        PriorityBreakdownChart(reminders: reminders)
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 700.ms)
                            .scale(begin: const Offset(0.95, 0.95)),

                        const SizedBox(height: 32),

                        Text(
                          'Completion Rate',
                          style: Theme.of(context).textTheme.titleLarge,
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 800.ms)
                            .slideY(begin: 0.2, end: 0),

                        const SizedBox(height: 16),

                        CompletionTrendChart(
                          completed: completed,
                          total: total,
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 900.ms)
                            .scale(begin: const Offset(0.95, 0.95)),

                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                );
              }

              return const SliverFillRemaining(
                child: Center(child: Text('No data')),
              );
            },
          ),
        ],
      ),
    );
  }
}
