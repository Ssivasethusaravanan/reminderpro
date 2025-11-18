import 'package:flow/core/services/notification_services.dart'
    show NotificationService;
import 'package:flow/core/theme/theme.dart' show AppTheme;
import 'package:flow/features/auth/presentation/bloc/auth_bloc.dart'
    show AuthBloc;
import 'package:flow/features/reminder/presentation/bloc/reminder_bloc.dart'
    show ReminderBloc;
import 'package:flow/features/reminder/presentation/bloc/reminder_event.dart'
    show LoadReminders;
import 'package:flow/firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_strategy/url_strategy.dart';
import 'core/theme/app_theme.dart';
import 'core/di/injection_container.dart' as di;

import 'routes/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Remove # from URLs for web
  setPathUrlStrategy();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final notificationService = NotificationService();
  await notificationService.initialize();
  await notificationService.createNotificationChannel();
  await notificationService.requestPermissions();

  // Initialize Dependency Injection
  await di.initializeDependencies();

  runApp(const RemindMeProApp());
}

class RemindMeProApp extends StatelessWidget {
  const RemindMeProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Auth BLoC - Added
        BlocProvider<AuthBloc>(
          create: (context) => di.sl<AuthBloc>(),
        ),
        // Reminder BLoC
        BlocProvider<ReminderBloc>(
          create: (context) =>
              di.sl<ReminderBloc>()..add(const LoadReminders()),
        ),
      ],
      child: MaterialApp.router(
        title: 'RemindMe Pro',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
