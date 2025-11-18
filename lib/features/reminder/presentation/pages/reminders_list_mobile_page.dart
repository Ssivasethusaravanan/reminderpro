import 'package:flow/core/theme/app_theme.dart' show AppColors;
import 'package:flow/core/utils/extensions.dart';
import 'package:flow/features/reminder/presentation/bloc/reminder_bloc.dart'
    show ReminderBloc;
import 'package:flow/features/reminder/presentation/bloc/reminder_event.dart'
    show DeleteReminderRequested, LoadReminders, MarkReminderCompleted;
import 'package:flow/features/reminder/presentation/bloc/reminders_state.dart'
    show ReminderError, ReminderLoaded, ReminderLoading, ReminderState;
import 'package:flow/features/reminder/presentation/widgets/reminder_list_item.dart'
    show ReminderListItem;
import 'package:flow/features/reminder/widgets/filter_chip.dart'
    show FilterChipWidget;
import 'package:flow/features/reminder/widgets/searchbar_widget.dart'
    show SearchBarWidget;
import 'package:flow/routes/route_names.dart' show RouteNames;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart' as goes;

class RemindersListMobilePage extends StatefulWidget {
  const RemindersListMobilePage({super.key});

  @override
  State<RemindersListMobilePage> createState() =>
      _RemindersListMobilePageState();
}

class _RemindersListMobilePageState extends State<RemindersListMobilePage> {
  String _selectedFilter = 'All';
  String _searchQuery = '';

  final List<String> _filters = [
    'All',
    'Active',
    'Completed',
    'Payment',
    'Meeting',
    'Recharge',
  ];

  @override
  void initState() {
    super.initState();
    // Load reminders on page init
    context.read<ReminderBloc>().add(const LoadReminders());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Search
          SliverAppBar(
            expandedHeight: 180,
            floating: true,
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
                        Text(
                          'My Reminders',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms)
                            .slideY(begin: 0.2, end: 0),
                        const SizedBox(height: 4),
                        BlocBuilder<ReminderBloc, ReminderState>(
                          builder: (context, state) {
                            if (state is ReminderLoaded) {
                              final count = state.reminders.length;
                              return Text(
                                '$count ${count == 1 ? 'reminder' : 'reminders'}',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: Colors.white.withOpacity(0.9),
                                    ),
                              );
                            }
                            return const SizedBox();
                          },
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 100.ms)
                            .slideY(begin: 0.2, end: 0),
                        const SizedBox(height: 16),
                        // Search Bar
                        SearchBarWidget(
                          onChanged: (value) {
                            setState(() {
                              _searchQuery = value;
                            });
                          },
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 200.ms)
                            .slideY(begin: 0.3, end: 0),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Filter Chips
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: _filters
                      .map((filter) => Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: FilterChipWidget(
                              label: filter,
                              isSelected: _selectedFilter == filter,
                              onSelected: (selected) {
                                setState(() {
                                  _selectedFilter = filter;
                                });
                              },
                            ),
                          ))
                      .toList(),
                ),
              ),
            )
                .animate()
                .fadeIn(duration: 400.ms, delay: 300.ms)
                .slideY(begin: 0.2, end: 0),
          ),

          // Reminders List
          BlocBuilder<ReminderBloc, ReminderState>(
            builder: (context, state) {
              if (state is ReminderLoading) {
                return const SliverFillRemaining(
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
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
                          'Oops! Something went wrong',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          state.message,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton.icon(
                          onPressed: () {
                            context
                                .read<ReminderBloc>()
                                .add(const LoadReminders());
                          },
                          icon: const Icon(Icons.refresh_rounded),
                          label: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                );
              }

              if (state is ReminderLoaded) {
                var reminders = state.reminders;

                // Apply filters
                if (_selectedFilter != 'All') {
                  if (_selectedFilter == 'Active') {
                    reminders = reminders.where((r) => !r.isCompleted).toList();
                  } else if (_selectedFilter == 'Completed') {
                    reminders = reminders.where((r) => r.isCompleted).toList();
                  } else {
                    reminders = reminders
                        .where((r) => r.type == _selectedFilter)
                        .toList();
                  }
                }

                // Apply search
                if (_searchQuery.isNotEmpty) {
                  reminders = reminders
                      .where((r) =>
                          r.title
                              .toLowerCase()
                              .contains(_searchQuery.toLowerCase()) ||
                          r.description
                              .toLowerCase()
                              .contains(_searchQuery.toLowerCase()))
                      .toList();
                }

                if (reminders.isEmpty) {
                  return SliverFillRemaining(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.inbox_rounded,
                            size: 80,
                            color: AppColors.textTertiary.withOpacity(0.5),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _searchQuery.isNotEmpty
                                ? 'No reminders found'
                                : 'No reminders yet',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _searchQuery.isNotEmpty
                                ? 'Try a different search'
                                : 'Create your first reminder!',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: AppColors.textTertiary,
                                ),
                          ),
                          const SizedBox(height: 24),
                          if (_searchQuery.isEmpty)
                            ElevatedButton.icon(
                              onPressed: () {
                                context.go(
                                    RouteNames.createReminderWithType(null));
                              },
                              icon: const Icon(Icons.add_rounded),
                              label: const Text('Create Reminder'),
                            ),
                        ],
                      ),
                    ),
                  );
                }

                return SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final reminder = reminders[index];
                        return ReminderListItem(
                          reminder: reminder,
                          onTap: () {
                            context
                                .go(RouteNames.reminderDetailPath(reminder.id));
                          },
                          onDismissed: (direction) {
                            context
                                .read<ReminderBloc>()
                                .add(DeleteReminderRequested(reminder.id));

                            context.showSnackBar('Reminder deleted');
                          },
                          onComplete: () {
                            context
                                .read<ReminderBloc>()
                                .add(MarkReminderCompleted(reminder.id));
                          },
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: (index * 50).ms)
                            .slideX(begin: 0.2, end: 0);
                      },
                      childCount: reminders.length,
                    ),
                  ),
                );
              }

              return const SliverFillRemaining(
                child: Center(
                  child: Text('No reminders'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
