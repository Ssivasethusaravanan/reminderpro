// lib4/presentation/screens/reminder/edit_reminder_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:flow/core/constance/app_colors.dart';
import 'package:flow/core/constance/app_dimensions.dart';
import 'package:flow/core/utils/validators.dart';
import 'package:flow/domain/entities/reminder.dart';
import 'package:flow/presentation/bloc/reminder/reminder_event.dart';
import 'package:flow/presentation/bloc/reminder/reminder_event.dart';
import 'package:flow/presentation/bloc/reminder/reminder_state.dart';
import 'package:flow/presentation/widgets/custom_button.dart';
import 'package:flow/presentation/widgets/custom_text_field.dart';

class EditReminderScreen extends StatefulWidget {
  final Reminder reminder;

  const EditReminderScreen({
    Key? key,
    required this.reminder,
  }) : super(key: key);

  @override
  State<EditReminderScreen> createState() => _EditReminderScreenState();
}

class _EditReminderScreenState extends State<EditReminderScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  final _tagController = TextEditingController();

  late DateTime _selectedDateTime;
  late Priority _selectedPriority;
  late ReminderCategory _selectedCategory;
  late bool _notificationEnabled;
  late int _notificationAdvanceMinutes;
  late List<String> _tags;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  void _initializeControllers() {
    _titleController = TextEditingController(text: widget.reminder.title);
    _descriptionController = TextEditingController(
      text: widget.reminder.description,
    );
    _selectedDateTime = widget.reminder.dateTime;
    _selectedPriority = widget.reminder.priority;
    _selectedCategory = widget.reminder.category;
    _notificationEnabled = widget.reminder.notificationEnabled;
    _notificationAdvanceMinutes = widget.reminder.notificationAdvanceMinutes;
    _tags = List<String>.from(widget.reminder.tags);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _tagController.dispose();
    super.dispose();
  }

  Future<void> _selectDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDateTime,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date != null && mounted) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_selectedDateTime),
      );

      if (time != null && mounted) {
        setState(() {
          _selectedDateTime = DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          );
        });
      }
    }
  }

  void _addTag() {
    final tag = _tagController.text.trim();
    if (tag.isNotEmpty && !_tags.contains(tag)) {
      setState(() {
        _tags.add(tag);
        _tagController.clear();
      });
    }
  }

  void _removeTag(String tag) {
    setState(() {
      _tags.remove(tag);
    });
  }

  void _handleUpdateReminder() {
    if (_formKey.currentState!.validate()) {
      final updatedReminder = widget.reminder.copyWith(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        dateTime: _selectedDateTime,
        priority: _selectedPriority,
        category: _selectedCategory,
        notificationEnabled: _notificationEnabled,
        notificationAdvanceMinutes: _notificationAdvanceMinutes,
        tags: _tags,
        updatedAt: DateTime.now(),
      );

      context.read<ReminderBloc>().add(
            UpdateReminder(reminder: updatedReminder),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Reminder'),
        elevation: 0,
      ),
      body: BlocListener<ReminderBloc, ReminderState>(
        listener: (context, state) {
          if (state.status == ReminderStateStatus.success) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Reminder updated successfully'),
                backgroundColor: AppColors.success,
              ),
            );
            Navigator.pop(context);
          } else if (state.status == ReminderStateStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content:
                    Text(state.errorMessage ?? 'Failed to update reminder'),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.paddingL),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomTextField(
                    controller: _titleController,
                    labelText: 'Title *',
                    hintText: 'Enter reminder title',
                    textInputAction: TextInputAction.next,
                    maxLength: 100,
                    validator: Validators.validateRequired,
                  ),
                  const SizedBox(height: AppDimensions.paddingM),
                  CustomTextField(
                    controller: _descriptionController,
                    labelText: 'Description',
                    hintText: 'Enter reminder description (optional)',
                    textInputAction: TextInputAction.newline,
                    maxLines: 4,
                    maxLength: 500,
                  ),
                  const SizedBox(height: AppDimensions.paddingM),
                  _buildDateTimeSelector(),
                  const SizedBox(height: AppDimensions.paddingM),
                  _buildPrioritySelector(),
                  const SizedBox(height: AppDimensions.paddingM),
                  _buildCategorySelector(),
                  const SizedBox(height: AppDimensions.paddingM),
                  _buildNotificationSettings(),
                  const SizedBox(height: AppDimensions.paddingM),
                  _buildTagsSection(),
                  const SizedBox(height: AppDimensions.paddingXL),
                  BlocBuilder<ReminderBloc, ReminderState>(
                    builder: (context, state) {
                      return CustomButton(
                        text: 'Update Reminder',
                        onPressed: _handleUpdateReminder,
                        isLoading: state.status == ReminderStateStatus.updating,
                        isFullWidth: true,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDateTimeSelector() {
    return Card(
      elevation: 1,
      child: ListTile(
        leading: const Icon(Icons.calendar_today, color: AppColors.primary),
        title: const Text('Date & Time'),
        subtitle: Text(
          DateFormat('MMM d, y - h:mm a').format(_selectedDateTime),
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: _selectDateTime,
      ),
    );
  }

  Widget _buildPrioritySelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Priority',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppDimensions.paddingS),
        Row(
          children: Priority.values.map((priority) {
            final isSelected = _selectedPriority == priority;
            Color color;
            switch (priority) {
              case Priority.high:
                color = AppColors.error;
                break;
              case Priority.medium:
                color = AppColors.warning;
                break;
              case Priority.low:
                color = AppColors.success;
                break;
            }

            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingS,
                ),
                child: FilterChip(
                  selected: isSelected,
                  label: Text(
                    priority.toString().split('.').last.toUpperCase(),
                    style: TextStyle(
                      color: isSelected ? Colors.white : color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  selectedColor: color,
                  backgroundColor: color.withOpacity(0.1),
                  onSelected: (selected) {
                    setState(() {
                      _selectedPriority = priority;
                    });
                  },
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildCategorySelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Category',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppDimensions.paddingS),
        Wrap(
          spacing: AppDimensions.paddingS,
          runSpacing: AppDimensions.paddingS,
          children: ReminderCategory.values.map((category) {
            final isSelected = _selectedCategory == category;
            IconData icon;
            Color color;

            switch (category) {
              case ReminderCategory.work:
                icon = Icons.work_outline;
                color = AppColors.primary;
                break;
              case ReminderCategory.personal:
                icon = Icons.person_outline;
                color = AppColors.info;
                break;
              case ReminderCategory.health:
                icon = Icons.favorite_outline;
                color = AppColors.error;
                break;
              case ReminderCategory.finance:
                icon = Icons.attach_money;
                color = AppColors.success;
                break;
              case ReminderCategory.shopping:
                icon = Icons.shopping_cart_outlined;
                color = AppColors.warning;
                break;
              case ReminderCategory.other:
                icon = Icons.label_outline;
                color = AppColors.textSecondary;
                break;
            }

            return FilterChip(
              selected: isSelected,
              avatar: Icon(
                icon,
                size: 18,
                color: isSelected ? Colors.white : color,
              ),
              label: Text(
                category.toString().split('.').last,
                style: TextStyle(
                  color: isSelected ? Colors.white : color,
                  fontWeight: FontWeight.w600,
                ),
              ),
              selectedColor: color,
              backgroundColor: color.withOpacity(0.1),
              onSelected: (selected) {
                setState(() {
                  _selectedCategory = category;
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildNotificationSettings() {
    return Card(
      elevation: 1,
      child: Column(
        children: [
          SwitchListTile(
            title: const Text('Enable Notification'),
            subtitle: const Text('Get notified before the reminder'),
            value: _notificationEnabled,
            activeColor: AppColors.primary,
            onChanged: (value) {
              setState(() {
                _notificationEnabled = value;
              });
            },
          ),
          if (_notificationEnabled) ...[
            const Divider(height: 1),
            ListTile(
              title: const Text('Notify me'),
              subtitle: Text('$_notificationAdvanceMinutes minutes before'),
              trailing: DropdownButton<int>(
                value: _notificationAdvanceMinutes,
                underline: const SizedBox(),
                items: const [
                  DropdownMenuItem(value: 5, child: Text('5 min')),
                  DropdownMenuItem(value: 15, child: Text('15 min')),
                  DropdownMenuItem(value: 30, child: Text('30 min')),
                  DropdownMenuItem(value: 60, child: Text('1 hour')),
                  DropdownMenuItem(value: 120, child: Text('2 hours')),
                  DropdownMenuItem(value: 1440, child: Text('1 day')),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _notificationAdvanceMinutes = value;
                    });
                  }
                },
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTagsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Tags',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppDimensions.paddingS),
        Row(
          children: [
            Expanded(
              child: CustomTextField(
                controller: _tagController,
                hintText: 'Add a tag',
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _addTag(),
              ),
            ),
            const SizedBox(width: AppDimensions.paddingS),
            IconButton(
              icon: const Icon(Icons.add_circle, color: AppColors.primary),
              onPressed: _addTag,
            ),
          ],
        ),
        if (_tags.isNotEmpty) ...[
          const SizedBox(height: AppDimensions.paddingS),
          Wrap(
            spacing: AppDimensions.paddingS,
            runSpacing: AppDimensions.paddingS,
            children: _tags.map((tag) {
              return Chip(
                label: Text(tag),
                deleteIcon: const Icon(Icons.close, size: 18),
                onDeleted: () => _removeTag(tag),
                backgroundColor: AppColors.primary.withOpacity(0.1),
                labelStyle: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                ),
              );
            }).toList(),
          ),
        ],
      ],
    );
  }
}
