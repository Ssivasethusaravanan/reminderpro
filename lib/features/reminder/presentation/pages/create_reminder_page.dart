import 'package:flow/core/constants/app_dimentions.dart' show AppDimensions;
import 'package:flow/core/theme/app_theme.dart' show AppColors;
import 'package:flow/features/reminder/presentation/bloc/reminders_state.dart'
    show ReminderCreated, ReminderError, ReminderState;
import 'package:flow/features/reminder/presentation/widgets/date_time_pick_field.dart'
    show DateTimePickerField;
import 'package:flow/features/reminder/presentation/widgets/reminder_type_selector.dart'
    show ReminderTypeSelector;
import 'package:flow/routes/route_names.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/reminder.dart';
import '../bloc/reminder_bloc.dart';
import '../bloc/reminder_event.dart';
import '../widgets/custom_text_field.dart';

class CreateReminderPage extends StatefulWidget {
  final String? initialType;

  const CreateReminderPage({
    super.key,
    this.initialType,
  });

  @override
  State<CreateReminderPage> createState() => _CreateReminderPageState();
}

class _CreateReminderPageState extends State<CreateReminderPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _amountController = TextEditingController();
  final _personNameController = TextEditingController();
  final _phoneController = TextEditingController();

  late String _selectedType;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String _priority = 'Medium';
  bool _repeatEnabled = false;
  String _repeatInterval = 'Daily';

  final List<String> _reminderTypes = [
    'Payment',
    'Recharge',
    'Meeting',
    'Money Owed',
    'Money Lent',
    'Custom',
  ];

  final List<String> _priorities = ['Low', 'Medium', 'High', 'Urgent'];
  final List<String> _repeatIntervals = [
    'Daily',
    'Weekly',
    'Monthly',
    'Yearly'
  ];

  @override
  void initState() {
    super.initState();
    _selectedType = widget.initialType ?? 'Payment';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _amountController.dispose();
    _personNameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ReminderBloc, ReminderState>(
        listener: (context, state) {
          if (state is ReminderCreated) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: const [
                    Icon(Icons.check_circle, color: Colors.white),
                    SizedBox(width: 12),
                    Text('Reminder created successfully!'),
                  ],
                ),
                backgroundColor: AppColors.success,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            );
            context.pop();
          } else if (state is ReminderError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        child: Scaffold(
          body: CustomScrollView(
            slivers: [
              // App Bar
              SliverAppBar(
                expandedHeight: 120,
                floating: false,
                pinned: true,
                backgroundColor: AppColors.background,
                leading: IconButton(
                  onPressed: () => context..go(RouteNames.home),
                  icon: const Icon(Icons.arrow_back_rounded),
                ),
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
                              'Create Reminder',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Never miss what matters',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: Colors.white.withOpacity(0.9),
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Form Content
              SliverToBoxAdapter(
                child: Form(
                  key: _formKey,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Reminder Type Section
                        Text(
                          'Reminder Type',
                          style: Theme.of(context).textTheme.titleMedium,
                        )
                            .animate()
                            .fadeIn(duration: 400.ms)
                            .slideY(begin: 0.2, end: 0),

                        const SizedBox(height: 12),

                        ReminderTypeSelector(
                          types: _reminderTypes,
                          selectedType: _selectedType,
                          onTypeSelected: (type) {
                            setState(() {
                              _selectedType = type;
                            });
                          },
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 100.ms)
                            .slideY(begin: 0.2, end: 0),

                        const SizedBox(height: 24),

                        // Basic Information
                        Text(
                          'Basic Information',
                          style: Theme.of(context).textTheme.titleMedium,
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 200.ms)
                            .slideY(begin: 0.2, end: 0),

                        const SizedBox(height: 12),

                        // Title Field
                        CustomTextField(
                          controller: _titleController,
                          label: 'Title',
                          hint: 'e.g., Pay electricity bill',
                          icon: Icons.title_rounded,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a title';
                            }
                            return null;
                          },
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 300.ms)
                            .slideX(begin: -0.2, end: 0),

                        const SizedBox(height: 16),

                        // Description Field
                        CustomTextField(
                          controller: _descriptionController,
                          label: 'Description (Optional)',
                          hint: 'Add more details...',
                          icon: Icons.description_rounded,
                          maxLines: 3,
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 400.ms)
                            .slideX(begin: -0.2, end: 0),

                        const SizedBox(height: 16),

                        // Conditional Fields based on type
                        if (_showAmountField()) ...[
                          CustomTextField(
                            controller: _amountController,
                            label: 'Amount',
                            hint: '₹ 0.00',
                            icon: Icons.currency_rupee_rounded,
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter amount';
                              }
                              return null;
                            },
                          )
                              .animate()
                              .fadeIn(duration: 400.ms, delay: 500.ms)
                              .slideX(begin: -0.2, end: 0),
                          const SizedBox(height: 16),
                        ],

                        if (_showPersonField()) ...[
                          CustomTextField(
                            controller: _personNameController,
                            label: 'Person Name',
                            hint: 'e.g., John Doe',
                            icon: Icons.person_rounded,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter person name';
                              }
                              return null;
                            },
                          )
                              .animate()
                              .fadeIn(duration: 400.ms, delay: 500.ms)
                              .slideX(begin: -0.2, end: 0),
                          const SizedBox(height: 16),
                        ],

                        if (_showPhoneField()) ...[
                          CustomTextField(
                            controller: _phoneController,
                            label: 'Phone Number (Optional)',
                            hint: '+91 1234567890',
                            icon: Icons.phone_rounded,
                            keyboardType: TextInputType.phone,
                          )
                              .animate()
                              .fadeIn(duration: 400.ms, delay: 600.ms)
                              .slideX(begin: -0.2, end: 0),
                          const SizedBox(height: 16),
                        ],

                        const SizedBox(height: 24),

                        // Date & Time Section
                        Text(
                          'Date & Time',
                          style: Theme.of(context).textTheme.titleMedium,
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 700.ms)
                            .slideY(begin: 0.2, end: 0),

                        const SizedBox(height: 12),

                        Row(
                          children: [
                            Expanded(
                              child: DateTimePickerField(
                                label: 'Date',
                                icon: Icons.calendar_today_rounded,
                                value: _selectedDate != null
                                    ? '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'
                                    : null,
                                hint: 'Select date',
                                onTap: () => _selectDate(context),
                              )
                                  .animate()
                                  .fadeIn(duration: 400.ms, delay: 800.ms)
                                  .slideX(begin: -0.2, end: 0),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: DateTimePickerField(
                                label: 'Time',
                                icon: Icons.access_time_rounded,
                                value: _selectedTime != null
                                    ? _selectedTime!.format(context)
                                    : null,
                                hint: 'Select time',
                                onTap: () => _selectTime(context),
                              )
                                  .animate()
                                  .fadeIn(duration: 400.ms, delay: 900.ms)
                                  .slideX(begin: 0.2, end: 0),
                            ),
                          ],
                        ),

                        const SizedBox(height: 24),

                        // Priority Section
                        Text(
                          'Priority',
                          style: Theme.of(context).textTheme.titleMedium,
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 1000.ms)
                            .slideY(begin: 0.2, end: 0),

                        const SizedBox(height: 12),

                        Wrap(
                          spacing: 8,
                          children: _priorities
                              .map((priority) => _buildPriorityChip(priority))
                              .toList(),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 1100.ms)
                            .slideY(begin: 0.2, end: 0),

                        const SizedBox(height: 24),

                        // Repeat Section
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AppColors.surfaceLight,
                            ),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.repeat_rounded,
                                    color: AppColors.primary,
                                    size: 24,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Repeat Reminder',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleSmall,
                                        ),
                                        Text(
                                          'Get reminded regularly',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                color: AppColors.textSecondary,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Switch(
                                    value: _repeatEnabled,
                                    onChanged: (value) {
                                      setState(() {
                                        _repeatEnabled = value;
                                      });
                                    },
                                    activeColor: AppColors.primary,
                                  ),
                                ],
                              ),
                              if (_repeatEnabled) ...[
                                const SizedBox(height: 16),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.background,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: DropdownButton<String>(
                                    value: _repeatInterval,
                                    isExpanded: true,
                                    underline: const SizedBox(),
                                    icon: const Icon(
                                        Icons.arrow_drop_down_rounded),
                                    items: _repeatIntervals
                                        .map((interval) => DropdownMenuItem(
                                              value: interval,
                                              child: Text(interval),
                                            ))
                                        .toList(),
                                    onChanged: (value) {
                                      setState(() {
                                        _repeatInterval = value!;
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ],
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 1200.ms)
                            .slideY(begin: 0.2, end: 0),

                        const SizedBox(height: 32),

                        // Create Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _createReminder,
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 18),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    AppDimensions.radiusL),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.add_rounded, size: 24),
                                const SizedBox(width: 8),
                                Text(
                                  'Create Reminder',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 1300.ms)
                            .slideY(begin: 0.3, end: 0, curve: Curves.easeOut),

                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  Widget _buildPriorityChip(String priority) {
    final isSelected = _priority == priority;
    Color chipColor;

    switch (priority) {
      case 'Low':
        chipColor = AppColors.info;
        break;
      case 'Medium':
        chipColor = AppColors.warning;
        break;
      case 'High':
        chipColor = AppColors.error;
        break;
      case 'Urgent':
        chipColor = const Color(0xFFDC2626);
        break;
      default:
        chipColor = AppColors.primary;
    }

    return FilterChip(
      label: Text(priority),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _priority = priority;
        });
      },
      backgroundColor: AppColors.surface,
      selectedColor: chipColor.withOpacity(0.2),
      checkmarkColor: chipColor,
      labelStyle: TextStyle(
        color: isSelected ? chipColor : AppColors.textPrimary,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
      side: BorderSide(
        color: isSelected ? chipColor : AppColors.surfaceLight,
        width: 1.5,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  bool _showAmountField() {
    return _selectedType == 'Payment' ||
        _selectedType == 'Recharge' ||
        _selectedType == 'Money Owed' ||
        _selectedType == 'Money Lent';
  }

  bool _showPersonField() {
    return _selectedType == 'Money Owed' ||
        _selectedType == 'Money Lent' ||
        _selectedType == 'Meeting';
  }

  bool _showPhoneField() {
    return _selectedType == 'Recharge' ||
        _selectedType == 'Money Owed' ||
        _selectedType == 'Money Lent';
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.primary,
              surface: AppColors.surface,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.primary,
              surface: AppColors.surface,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  void _createReminder() {
    if (_formKey.currentState!.validate()) {
      if (_selectedDate == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select a date'),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }
      if (_selectedTime == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select a time'),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }

      // Combine date and time
      final dateTime = DateTime(
        _selectedDate!.year,
        _selectedDate!.month,
        _selectedDate!.day,
        _selectedTime!.hour,
        _selectedTime!.minute,
      );

      // Create reminder entities
      final reminder = Reminder(
        id: const Uuid().v4(),
        title: _titleController.text,
        description: _descriptionController.text,
        type: _selectedType,
        dateTime: dateTime,
        priority: _priority,
        repeatEnabled: _repeatEnabled,
        repeatInterval: _repeatEnabled ? _repeatInterval : null,
        amount: _amountController.text.isNotEmpty
            ? double.tryParse(_amountController.text)
            : null,
        personName: _personNameController.text.isNotEmpty
            ? _personNameController.text
            : null,
        phoneNumber:
            _phoneController.text.isNotEmpty ? _phoneController.text : null,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Dispatch event to BLoC
      context.read<ReminderBloc>().add(CreateReminderSubmitted(reminder));
    }
  }
}
