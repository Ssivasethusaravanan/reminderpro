import 'package:flow/features/auth/presentation/pages/login_page.dart'
    show LoginPage;
import 'package:flow/features/auth/presentation/pages/sign_up_page.dart'
    show SignUpPage;
import 'package:flow/features/reminder/presentation/pages/create_reminder_page.dart'
    show CreateReminderPage;
import 'package:flow/features/reminder/presentation/pages/reminder_detail_page.dart'
    show ReminderDetailPage;
import 'package:flow/features/reminder/presentation/pages/reminders_list_page.dart'
    show RemindersListPage;
import 'package:flow/features/statistics/presentation/pages/statistic_page.dart'
    show StatisticsPage;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/splash/presentation/pages/splash_page.dart';
import '../features/home/presentation/pages/home_page.dart';
import '../features/profile/presentation/pages/profile_page.dart';
import 'route_names.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: RouteNames.splash,
    debugLogDiagnostics: true,
    routes: [
      // Splash Route
      GoRoute(
        path: RouteNames.splash,
        name: RouteNames.splash,
        builder: (context, state) => const SplashPage(),
      ),

      // Login Route - Added
      GoRoute(
        path: RouteNames.login,
        name: RouteNames.login,
        builder: (context, state) => const LoginPage(),
      ),

      // Home Route
      GoRoute(
        path: RouteNames.home,
        name: RouteNames.home,
        builder: (context, state) => const HomePage(),
      ),

      // Reminders List Route
      GoRoute(
        path: RouteNames.remindersList,
        name: RouteNames.remindersList,
        builder: (context, state) => const RemindersListPage(),
      ),

      // Statistics Route
      GoRoute(
        path: RouteNames.statistics,
        name: RouteNames.statistics,
        builder: (context, state) => const StatisticsPage(),
      ),
//Sign up
      GoRoute(
        path: RouteNames.signUp,
        name: RouteNames.signUp,
        builder: (context, state) => const SignUpPage(),
      ),
      // Profile Route
      GoRoute(
        path: RouteNames.profile,
        name: RouteNames.profile,
        builder: (context, state) => const ProfilePage(),
      ),

      // Create Reminder Route (Nested under home)
      GoRoute(
        path: '${RouteNames.home}/${RouteNames.createReminderRelative}',
        name: RouteNames.createReminder,
        pageBuilder: (context, state) {
          final reminderType = state.uri.queryParameters['type'];
          return CustomTransitionPage(
            key: state.pageKey,
            child: CreateReminderPage(
              initialType: reminderType,
            ),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 1),
                  end: Offset.zero,
                ).animate(CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeInOut,
                )),
                child: child,
              );
            },
          );
        },
      ),

      // Reminder Detail Route
      GoRoute(
        path: '${RouteNames.home}/${RouteNames.reminderDetailRelative}/:id',
        name: RouteNames.reminderDetail,
        pageBuilder: (context, state) {
          final reminderId = state.pathParameters['id']!;
          return CustomTransitionPage(
            key: state.pageKey,
            child: ReminderDetailPage(reminderId: reminderId),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
          );
        },
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Page not found: ${state.uri}'),
      ),
    ),
  );
}
