import 'package:flow/core/theme/app_theme.dart' show AppColors;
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
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/utils/extensions.dart';
import '../../../../../routes/route_names.dart';

class RemindersListWebPage extends StatefulWidget {
  const RemindersListWebPage({super.key});

  @override
  State<RemindersListWebPage> createState() => _RemindersListWebPageState();
}

class _RemindersListWebPageState extends State<RemindersListWebPage> {
  String _selectedFilter = 'All';
  String _searchQuery = '';
  String _sortBy = 'Date';

  final List<String> _filters = [
    'All',
    'Active',
    'Completed',
    'Payment',
    'Meeting',
    'Recharge',
    'Money Owed',
    'Money Lent',
  ];

  final List<String> _sortOptions = ['Date', 'Priority', 'Type'];

  @override
  void initState() {
    super.initState();
    context.read<ReminderBloc>().add(const LoadReminders());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Header Section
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'All Reminders',
                            style: Theme.of(context)
                                .textTheme
                                .headlineLarge
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                          )
                              .animate()
                              .fadeIn(duration: 400.ms)
                              .slideY(begin: 0.2, end: 0),
                          const SizedBox(height: 8),
                          BlocBuilder<ReminderBloc, ReminderState>(
                            builder: (context, state) {
                              if (state is ReminderLoaded) {
                                final count = state.reminders.length;
                                return Text(
                                  '$count total ${count == 1 ? 'reminder' : 'reminders'}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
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
                        ],
                      ),
                    ),
                    // Sort Dropdown
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.sort_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          DropdownButton<String>(
                            value: _sortBy,
                            underline: const SizedBox(),
                            dropdownColor: AppColors.surface,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                            icon: const Icon(
                              Icons.arrow_drop_down_rounded,
                              color: Colors.white,
                            ),
                            items: _sortOptions
                                .map((option) => DropdownMenuItem(
                                      value: option,
                                      child: Text(option),
                                    ))
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                _sortBy = value!;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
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

          // Filter Chips
          Container(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 32),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _filters
                  .map((filter) => FilterChipWidget(
                        label: filter,
                        isSelected: _selectedFilter == filter,
                        onSelected: (selected) {
                          setState(() {
                            _selectedFilter = filter;
                          });
                        },
                      ))
                  .toList(),
            ),
          )
              .animate()
              .fadeIn(duration: 400.ms, delay: 300.ms)
              .slideY(begin: 0.2, end: 0),

          const Divider(height: 1),

          // Reminders Grid/List
          Expanded(
            child: BlocBuilder<ReminderBloc, ReminderState>(
              builder: (context, state) {
                if (state is ReminderLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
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
                          'Oops! Something went wrong',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          state.message,
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                        ),
                        const SizedBox(height: 32),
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
                  );
                }

                if (state is ReminderLoaded) {
                  var reminders = state.reminders;

                  // Apply filters
                  if (_selectedFilter != 'All') {
                    if (_selectedFilter == 'Active') {
                      reminders =
                          reminders.where((r) => !r.isCompleted).toList();
                    } else if (_selectedFilter == 'Completed') {
                      reminders =
                          reminders.where((r) => r.isCompleted).toList();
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

                  // Apply sorting
                  if (_sortBy == 'Date') {
                    reminders.sort((a, b) => b.dateTime.compareTo(a.dateTime));
                  } else if (_sortBy == 'Priority') {
                    final priorityOrder = {
                      'Urgent': 0,
                      'High': 1,
                      'Medium': 2,
                      'Low': 3
                    };
                    reminders.sort((a, b) => (priorityOrder[a.priority] ?? 4)
                        .compareTo(priorityOrder[b.priority] ?? 4));
                  } else if (_sortBy == 'Type') {
                    reminders.sort((a, b) => a.type.compareTo(b.type));
                  }

                  if (reminders.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.inbox_rounded,
                            size: 100,
                            color: AppColors.textTertiary.withOpacity(0.5),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            _searchQuery.isNotEmpty
                                ? 'No reminders found'
                                : 'No reminders yet',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _searchQuery.isNotEmpty
                                ? 'Try adjusting your search or filters'
                                : 'Create your first reminder to get started!',
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      color: AppColors.textTertiary,
                                    ),
                          ),
                          const SizedBox(height: 32),
                          if (_searchQuery.isEmpty)
                            ElevatedButton.icon(
                              onPressed: () {
                                context.go(
                                    RouteNames.createReminderWithType(null));
                              },
                              icon: const Icon(Icons.add_rounded, size: 24),
                              label: const Text('Create Reminder'),
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 32,
                                  vertical: 20,
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  }

                  // Grid View for Web (2 columns)
                  return GridView.builder(
                    padding: const EdgeInsets.all(32),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisExtent: 140,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                    ),
                    itemCount: reminders.length,
                    itemBuilder: (context, index) {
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
                          .scale(
                            begin: const Offset(0.95, 0.95),
                            end: const Offset(1, 1),
                          );
                    },
                  );
                }

                return const Center(
                  child: Text('No reminders'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
