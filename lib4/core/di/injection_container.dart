// lib4/core/di/injection_container.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import '../../data/datasources/remote/firebase_auth_datasource.dart';
import '../../data/datasources/remote/firebase_reminder_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/reminder_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/reminder_repository.dart';
import '../../presentation/bloc/auth/auth_bloc.dart';
import '../../presentation/bloc/reminder/reminder_bloc.dart';
import '../../services/notification_service.dart';

final getIt = GetIt.instance;

Future<void> setupDependencyInjection() async {
  // External dependencies
  getIt.registerLazySingleton(() => FirebaseAuth.instance);
  getIt.registerLazySingleton(() => FirebaseFirestore.instance);
  getIt.registerLazySingleton(() => NotificationService());

  // Data sources
  getIt.registerLazySingleton<FirebaseAuthDataSource>(
    () => FirebaseAuthDataSourceImpl(
      firebaseAuth: getIt(),
      firestore: getIt(),
    ),
  );

  getIt.registerLazySingleton<FirebaseReminderDataSource>(
    () => FirebaseReminderDataSourceImpl(
      firestore: getIt(),
    ),
  );

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      authDataSource: getIt(),
    ),
  );

  getIt.registerLazySingleton<ReminderRepository>(
    () => ReminderRepositoryImpl(
      remoteDataSource: getIt(),
    ),
  );

  // Blocs
  getIt.registerFactory(
    () => AuthBloc(
      authRepository: getIt(),
    ),
  );

  getIt.registerFactory(
    () => ReminderBloc(
      reminderRepository: getIt(),
    ),
  );

  // Initialize notification service
  await getIt<NotificationService>().initialize();
}
