import 'package:flow/core/theme/app_theme.dart' show AppColors;
import 'package:flow/features/auth/presentation/bloc/auth_bloc.dart'
    show AuthBloc;
import 'package:flow/features/auth/presentation/bloc/auth_event.dart'
    show SignOutRequested;
import 'package:flow/features/reminder/presentation/bloc/reminder_bloc.dart'
    show ReminderBloc;
import 'package:flow/features/reminder/presentation/bloc/reminders_state.dart'
    show ReminderLoaded, ReminderState;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/utils/extensions.dart';

import '../../widgets/profile_header.dart';
import '../../widgets/settings_tile.dart';
import '../../widgets/stats_row.dart';

class ProfileWebPage extends StatelessWidget {
  const ProfileWebPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(40),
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
                children: [
                  const ProfileHeader(isWeb: true)
                      .animate()
                      .fadeIn(duration: 400.ms)
                      .scale(begin: const Offset(0.95, 0.95)),
                  const SizedBox(height: 32),
                  BlocBuilder<ReminderBloc, ReminderState>(
                    builder: (context, state) {
                      if (state is ReminderLoaded) {
                        final total = state.reminders.length;
                        final completed =
                            state.reminders.where((r) => r.isCompleted).length;
                        final active = total - completed;

                        return StatsRow(
                          total: total,
                          active: active,
                          completed: completed,
                          isWeb: true,
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 200.ms)
                            .slideY(begin: 0.2, end: 0);
                      }
                      return const SizedBox();
                    },
                  ),
                ],
              ),
            ),

            // Settings Content - 2 Column Layout
            Padding(
              padding: const EdgeInsets.all(40),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left Column
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Account',
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 300.ms)
                            .slideY(begin: 0.2, end: 0),
                        const SizedBox(height: 20),
                        SettingsTile(
                          icon: Icons.person_outline_rounded,
                          title: 'Edit Profile',
                          subtitle: 'Change your name and photo',
                          onTap: () => _showComingSoon(context),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 350.ms)
                            .slideX(begin: -0.2, end: 0),
                        SettingsTile(
                          icon: Icons.lock_outline_rounded,
                          title: 'Change Password',
                          subtitle: 'Update your password',
                          onTap: () => _showComingSoon(context),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 400.ms)
                            .slideX(begin: -0.2, end: 0),
                        SettingsTile(
                          icon: Icons.email_outlined,
                          title: 'Email Notifications',
                          subtitle: 'Manage email preferences',
                          trailing: Switch(
                            value: true,
                            onChanged: (value) {},
                            activeColor: AppColors.primary,
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 450.ms)
                            .slideX(begin: -0.2, end: 0),
                        const SizedBox(height: 32),
                        Text(
                          'App Settings',
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 500.ms)
                            .slideY(begin: 0.2, end: 0),
                        const SizedBox(height: 20),
                        SettingsTile(
                          icon: Icons.notifications_outlined,
                          title: 'Notifications',
                          subtitle: 'Manage push notifications',
                          trailing: Switch(
                            value: true,
                            onChanged: (value) {},
                            activeColor: AppColors.primary,
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 550.ms)
                            .slideX(begin: -0.2, end: 0),
                        SettingsTile(
                          icon: Icons.dark_mode_outlined,
                          title: 'Dark Mode',
                          subtitle: 'Currently enabled',
                          trailing: Switch(
                            value: true,
                            onChanged: (value) {},
                            activeColor: AppColors.primary,
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 600.ms)
                            .slideX(begin: -0.2, end: 0),
                        SettingsTile(
                          icon: Icons.language_rounded,
                          title: 'Language',
                          subtitle: 'English',
                          onTap: () => _showComingSoon(context),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 650.ms)
                            .slideX(begin: -0.2, end: 0),
                      ],
                    ),
                  ),

                  const SizedBox(width: 40),

                  // Right Column
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'More',
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 700.ms)
                            .slideY(begin: 0.2, end: 0),

                        const SizedBox(height: 20),

                        SettingsTile(
                          icon: Icons.help_outline_rounded,
                          title: 'Help & Support',
                          subtitle: 'Get help or contact us',
                          onTap: () => _showComingSoon(context),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 750.ms)
                            .slideX(begin: 0.2, end: 0),

                        SettingsTile(
                          icon: Icons.info_outline_rounded,
                          title: 'About',
                          subtitle: 'App version 1.0.0',
                          onTap: () => _showAboutDialog(context),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 800.ms)
                            .slideX(begin: 0.2, end: 0),

                        SettingsTile(
                          icon: Icons.privacy_tip_outlined,
                          title: 'Privacy Policy',
                          subtitle: 'Read our privacy policy',
                          onTap: () => _showComingSoon(context),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 850.ms)
                            .slideX(begin: 0.2, end: 0),

                        const SizedBox(height: 32),

                        // Logout Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => _showLogoutDialog(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.error,
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.logout_rounded, size: 24),
                                const SizedBox(width: 12),
                                Text(
                                  'Logout',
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
                            .fadeIn(duration: 400.ms, delay: 900.ms)
                            .slideY(begin: 0.3, end: 0),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Footer
            Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: Column(
                children: [
                  Text(
                    'RemindMe Pro',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textTertiary,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Version 1.0.0 • Made with ❤️',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textTertiary,
                        ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 400.ms, delay: 1000.ms),
          ],
        ),
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Coming Soon'),
        content:
            const Text('This feature will be available in a future update.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'RemindMe Pro',
      applicationVersion: '1.0.0',
      applicationIcon: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: AppColors.primaryGradient,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(
          Icons.notifications_active_rounded,
          color: Colors.white,
          size: 32,
        ),
      ),
      children: [
        const Text('Never miss a moment with RemindMe Pro.'),
        const SizedBox(height: 16),
        const Text('A beautiful, feature-rich reminder app.'),
      ],
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<AuthBloc>().add(SignOutRequested());

              // 2. Navigate using grouter
              context.go('/login');
              context.showSnackBar('Logged out successfully', isError: false);
              // TODO: Implement actual logout
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
