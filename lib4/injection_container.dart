// lib4/injection_container.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/datasources/remote/firebase_auth_datasource.dart';
import 'data/datasources/remote/firebase_reminder_datasource.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/reminder_repository_impl.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/repositories/reminder_repository.dart';
import 'presentation/bloc/auth/auth_bloc.dart';
import 'presentation/bloc/reminder/reminder_bloc.dart';
import 'services/notification_service.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  // External Dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);

  // Services
  sl.registerLazySingleton<NotificationService>(() => NotificationService());

  // Data Sources
  sl.registerLazySingleton<FirebaseAuthDataSource>(
    () => FirebaseAuthDataSourceImpl(
      firebaseAuth: sl(),
      firestore: sl(),
    ),
  );

  sl.registerLazySingleton<FirebaseReminderDataSource>(
    () => FirebaseReminderDataSourceImpl(
      firestore: sl(),
    ),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      authDataSource: sl(),
    ),
  );

  sl.registerLazySingleton<ReminderRepository>(
    () => ReminderRepositoryImpl(
      remoteDataSource: sl(),
    ),
  );

  // Blocs
  sl.registerFactory(
    () => AuthBloc(
      authRepository: sl(),
    ),
  );

  sl.registerFactory(
    () => ReminderBloc(
      reminderRepository: sl(),
    ),
  );
}
