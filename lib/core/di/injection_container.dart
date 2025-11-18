import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flow/core/services/alarm_services.dart'
    show ReminderAlarmService;
import 'package:flow/core/services/reminder_alarm_service.dart'
    show ReminderAlarmService;
import 'package:flow/features/auth/data/datasources/auth_repository_impl.dart'
    show AuthRepositoryImpl;
import 'package:flow/features/auth/domain/usecases/reset_password_use_case.dart'
    show ResetPasswordUseCase;
import 'package:flow/features/auth/domain/usecases/sign_in_use_case.dart'
    show SignInUseCase;
import 'package:flow/features/auth/domain/usecases/sign_up_case.dart'
    show SignOutUseCase;
import 'package:flow/features/auth/domain/usecases/sign_up_usecase.dart'
    show SignUpUseCase;
import 'package:flow/features/reminder/data/datasources/reminder_repository_impl.dart'
    show ReminderRepositoryImpl;
import 'package:flow/features/reminder/domain/usecases/create_reminder.dart'
    show CreateReminderUseCase;
import 'package:flow/features/reminder/domain/usecases/get_reminder.dart'
    show GetRemindersUseCase;
import 'package:flow/features/reminder/presentation/bloc/reminder_bloc.dart'
    show ReminderBloc;
import 'package:get_it/get_it.dart';

import '../../features/reminder/data/datasources/reminder_remote_datasource.dart'
    show ReminderRemoteDataSource, ReminderRemoteDataSourceImpl;
import '../../features/reminder/domain/entities/reminder_repositories.dart'
    show ReminderRepository;

// ==================== AUTH IMPORTS ====================
import 'package:flow/features/auth/data/datasources/auth_remote_datasources.dart'
    show AuthRemoteDataSource, AuthRemoteDataSourceImpl;

import 'package:flow/features/auth/domain/repository/auth_repository.dart'
    show AuthRepository;

import 'package:flow/features/auth/presentation/bloc/auth_bloc.dart'
    show AuthBloc;

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  // ==================== FIREBASE ====================
  sl.registerLazySingleton<FirebaseDatabase>(() => FirebaseDatabase.instance);
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);

  // Services
  sl.registerLazySingleton<ReminderAlarmService>(() => ReminderAlarmService());

  // ==================== AUTH FEATURE ====================
  // Data Sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(firebaseAuth: sl()),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => SignInUseCase(sl()));
  sl.registerLazySingleton(() => SignUpUseCase(sl())); // NEW
  sl.registerLazySingleton(() => ResetPasswordUseCase(sl()));
  sl.registerLazySingleton(() => SignOutUseCase(sl()));

  // BLoC
  sl.registerFactory(
    () => AuthBloc(
      signInUseCase: sl(),
      signUpUseCase: sl(), // NEW
      resetPasswordUseCase: sl(),
      signOutUseCase: sl(),
    ),
  );

  // ==================== REMINDER FEATURE ====================
  // Data Sources
  sl.registerLazySingleton<ReminderRemoteDataSource>(
    () => ReminderRemoteDataSourceImpl(database: sl()),
  );

  // Repositories
  sl.registerLazySingleton<ReminderRepository>(
    () => ReminderRepositoryImpl(remoteDataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetRemindersUseCase(sl()));
  sl.registerLazySingleton(() => CreateReminderUseCase(sl()));

  // BLoC
  sl.registerFactory(
    () => ReminderBloc(
      getRemindersUseCase: sl(),
      createReminderUseCase: sl(),
      reminderAlarmService: sl(),
    ),
  );
}
