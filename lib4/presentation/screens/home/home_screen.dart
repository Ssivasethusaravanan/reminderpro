// lib4/presentation/screens/home/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flow/core/constance/app_colors.dart';
import 'package:flow/core/constance/app_dimensions.dart';
import '../../../domain/entities/reminder.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_event.dart';
import '../../bloc/auth/auth_state.dart';
import '../../bloc/reminder/reminder_bloc.dart';
import '../../bloc/reminder/reminder_event.dart';
import '../../bloc/reminder/reminder_state.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/error_view.dart';
import '../../widgets/loading_indicator.dart';
import '../../widgets/reminder_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ReminderStatus? _selectedFilter;

  @override
  void initState() {
    super.initState();
    _loadReminders();
  }

  void _loadReminders() {
    final authState = context.read<AuthBloc>().state;
    if (authState.user != null) {
      context.read<ReminderBloc>().add(
            WatchReminders(userId: authState.user!.id),
          );
    }
  }

  void _handleSignOut() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<AuthBloc>().add(const AuthSignOutRequested());
              Navigator.pop(context);
            },
            child: const Text(
              'Sign Out',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToCreateReminder() {
    Navigator.pushNamed(context, '/create-reminder');
  }

  void _navigateToReminderDetail(Reminder reminder) {
    context.read<ReminderBloc>().add(SelectReminder(reminder: reminder));
    Navigator.pushNamed(context, '/reminder-detail');
  }

  void _handleMarkAsCompleted(String reminderId) {
    context.read<ReminderBloc>().add(
          MarkReminderAsCompleted(reminderId: reminderId),
        );
  }

  void _handleDeleteReminder(String reminderId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Reminder'),
        content: const Text('Are you sure you want to delete this reminder?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<ReminderBloc>().add(
                    DeleteReminder(reminderId: reminderId),
                  );
              Navigator.pop(context);
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  void _handleFilterChange(ReminderStatus? status) {
    setState(() {
      _selectedFilter = status;
    });
    context.read<ReminderBloc>().add(
          FilterRemindersByStatus(status: status),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Reminders'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
          PopupMenuButton(
            icon: const Icon(Icons.more_vert),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'profile',
                child: Row(
                  children: [
                    Icon(Icons.person_outline),
                    SizedBox(width: AppDimensions.paddingS),
                    Text('Profile'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'settings',
                child: Row(
                  children: [
                    Icon(Icons.settings_outlined),
                    SizedBox(width: AppDimensions.paddingS),
                    Text('Settings'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'signout',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: AppColors.error),
                    SizedBox(width: AppDimensions.paddingS),
                    Text('Sign Out', style: TextStyle(color: AppColors.error)),
                  ],
                ),
              ),
            ],
            onSelected: (value) {
              switch (value) {
                case 'profile':
                  Navigator.pushNamed(context, '/profile');
                  break;
                case 'settings':
                  Navigator.pushNamed(context, '/settings');
                  break;
                case 'signout':
                  _handleSignOut();
                  break;
              }
            },
          ),
        ],
      ),
      body: BlocConsumer<ReminderBloc, ReminderState>(
        listener: (context, state) {
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: AppColors.error,
              ),
            );
          }
          if (state.successMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.successMessage!),
                backgroundColor: AppColors.success,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state.status == ReminderStateStatus.loading &&
              state.reminders.isEmpty) {
            return const LoadingIndicator(message: 'Loading reminders...');
          }

          if (state.status == ReminderStateStatus.error &&
              state.reminders.isEmpty) {
            return ErrorView(
              message: state.errorMessage ?? 'Failed to load reminders',
              onRetry: _loadReminders,
            );
          }

          final reminders = state.filteredReminders;

          if (reminders.isEmpty) {
            return EmptyState(
              icon: Icons.event_note,
              title: _selectedFilter != null
                  ? 'No reminders found'
                  : 'No reminders yet',
              message: _selectedFilter != null
                  ? 'Try changing your filter'
                  : 'Create your first reminder to get started',
              actionText: _selectedFilter != null ? null : 'Create Reminder',
              onAction:
                  _selectedFilter != null ? null : _navigateToCreateReminder,
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              final authState = context.read<AuthBloc>().state;
              if (authState.user != null) {
                context.read<ReminderBloc>().add(
                      RefreshReminders(userId: authState.user!.id),
                    );
              }
            },
            child: Column(
              children: [
                if (_selectedFilter != null) _buildFilterChip(),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(
                      top: AppDimensions.paddingS,
                      bottom: AppDimensions.paddingXL,
                    ),
                    itemCount: reminders.length,
                    itemBuilder: (context, index) {
                      final reminder = reminders[index];
                      return ReminderCard(
                        reminder: reminder,
                        onTap: () => _navigateToReminderDetail(reminder),
                        onComplete: () => _handleMarkAsCompleted(reminder.id),
                        onDelete: () => _handleDeleteReminder(reminder.id),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToCreateReminder,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildFilterChip() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      child: Wrap(
        spacing: AppDimensions.paddingS,
        children: [
          Chip(
            label: Text(
              'Filter: ${_selectedFilter.toString().split('.').last}',
            ),
            deleteIcon: const Icon(Icons.close, size: 18),
            onDeleted: () => _handleFilterChange(null),
            backgroundColor: AppColors.primary.withOpacity(0.1),
            labelStyle: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter Reminders'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: ReminderStatus.values.map((status) {
            return RadioListTile<ReminderStatus?>(
              title: Text(status.toString().split('.').last.toUpperCase()),
              value: status,
              groupValue: _selectedFilter,
              onChanged: (value) {
                Navigator.pop(context);
                _handleFilterChange(value);
              },
            );
          }).toList()
            ..insert(
              0,
              RadioListTile<ReminderStatus?>(
                title: const Text('ALL'),
                value: null,
                groupValue: _selectedFilter,
                onChanged: (value) {
                  Navigator.pop(context);
                  _handleFilterChange(value);
                },
              ),
            ),
        ),
      ),
    );
  }
}
