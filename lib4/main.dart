// lib4/main.dart
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flow/core/constance/app_config.dart';
import 'package:flow/domain/entities/reminder.dart';
import 'package:flow/firebase_options.dart';
import 'package:flow/presentation/screens/profile/profile_screen.dart';
import 'package:flow/presentation/screens/remainder/create_reminder_screen.dart';
import 'package:flow/presentation/screens/remainder/edit_reminder_screen.dart';
import 'package:flow/presentation/screens/remainder/reminder_detail_screen.dart';
import 'package:flow/presentation/screens/settings/settings_screen.dart';
import 'package:flow/presentation/screens/splash/splash_screen.dart';
import 'package:timezone/data/latest.dart' as tz;

import 'core/theme/app_theme.dart';

import 'injection_container.dart' as di;
import 'presentation/bloc/auth/auth_bloc.dart';
import 'presentation/bloc/auth/auth_event.dart';
import 'presentation/bloc/auth/auth_state.dart';
import 'presentation/bloc/reminder/reminder_bloc.dart';
import 'presentation/screens/auth/forgot_password_screen.dart';
import 'presentation/screens/auth/login_screen.dart';
import 'presentation/screens/auth/signup_screen.dart';
import 'presentation/screens/home/home_screen.dart';

import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize timezone database
  tz.initializeTimeZones();

  // Initialize dependency injection
  await di.initializeDependencies();

  // Initialize notification service
  await di.sl<NotificationService>().initialize();

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (context) =>
              di.sl<AuthBloc>()..add(const AuthCheckRequested()),
        ),
        BlocProvider<ReminderBloc>(
          create: (context) => di.sl<ReminderBloc>(),
        ),
      ],
      child: MaterialApp(
        // title: AppConfig.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,
        initialRoute: '/',
        onGenerateRoute: _onGenerateRoute,
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
            child: child!,
          );
        },
      ),
    );
  }

  Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
        );

      case '/login':
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        );

      case '/signup':
        return MaterialPageRoute(
          builder: (_) => const SignUpScreen(),
        );

      case '/forgot-password':
        return MaterialPageRoute(
          builder: (_) => const ForgotPasswordScreen(),
        );

      case '/home':
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        );

      case '/create-reminder':
        return MaterialPageRoute(
          builder: (_) => const CreateReminderScreen(),
        );

      case '/reminder-detail':
        return MaterialPageRoute(
          builder: (_) => const ReminderDetailScreen(),
        );

      case '/edit-reminder':
        final reminder = settings.arguments as Reminder?;
        if (reminder == null) {
          return MaterialPageRoute(
            builder: (_) => const Scaffold(
              body: Center(child: Text('Error: No reminder data provided')),
            ),
          );
        }
        return MaterialPageRoute(
          builder: (_) => EditReminderScreen(reminder: reminder),
        );

      case '/profile':
        return MaterialPageRoute(
          builder: (_) => const ProfileScreen(),
        );

      case '/settings':
        return MaterialPageRoute(
          builder: (_) => const SettingsScreen(),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
